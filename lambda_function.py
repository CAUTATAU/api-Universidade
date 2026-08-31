"""
Lambda roteadora do fluxo WhatsApp -> Agente Academico.

Disparada por evento SQS (fila whatsapp-messages). Para cada mensagem:
  1. Extrai phone, message, instance do body.
  2. Busca a sessao no DynamoDB (Unifor-users, chave phone).
  3. Sem sessao          -> manda link de login, nao chama o agente.
  4. Sessao sem token    -> avisa que a sessao expirou, nao chama o agente.
  5. Sessao com token    -> chama o agente via HTTP (AGENT_CHAT_URL) e manda
                            a resposta de volta pelo Evolution API.

Variaveis de ambiente esperadas:
  DYNAMODB_TABLE_NAME  (default "Unifor-users")
  AGENT_CHAT_URL       ex: http://agente-strands-alb-xxxx.us-east-1.elb.amazonaws.com/chat
  EVOLUTION_BASE_URL   ex: http://<host-evolution>:8080
  EVOLUTION_API_KEY
  FRONTEND_LOGIN_URL   ex: https://front-api-unifor-tcc.vercel.app
"""
import json
import os
import time
import urllib.request
import urllib.error
import boto3

REGION = os.environ.get("AWS_REGION", "us-east-1")
DYNAMODB_TABLE_NAME = os.environ.get("DYNAMODB_TABLE_NAME", "Unifor-users")
AGENT_CHAT_URL = os.environ["AGENT_CHAT_URL"]
EVOLUTION_BASE_URL = os.environ["EVOLUTION_BASE_URL"]
EVOLUTION_API_KEY = os.environ["EVOLUTION_API_KEY"]
FRONTEND_LOGIN_URL = os.environ.get("FRONTEND_LOGIN_URL", "")

dynamodb = boto3.resource("dynamodb", region_name=REGION)
table = dynamodb.Table(DYNAMODB_TABLE_NAME)

DEFAULT_AGENT_REPLY = "Recebi uma resposta do agente, mas não consegui interpretar o texto."


def lambda_handler(event, context):
    for record in event.get("Records", []):
        process_record(record)
    return {"statusCode": 200}


def process_record(record):
    body = json.loads(record["body"])
    phone = body["phone"]
    message = body["message"]
    instance = body["instance"]

    session = get_session(phone)

    if session is None:
        send_whatsapp_message(phone, instance, login_link_message(phone))
        return

    access_token = session.get("access_token")
    if not access_token:
        send_whatsapp_message(
            phone,
            instance,
            "Sua sessão expirou. Acesse o link para entrar novamente:\n" + login_url(phone),
        )
        return

    agent_text = call_agent(message, phone, access_token)
    send_whatsapp_message(phone, instance, agent_text)


def get_session(phone):
    response = table.get_item(Key={"phone": phone})
    item = response.get("Item")
    if item is None:
        return None
    # o TTL do Dynamo ja remove itens expirados sozinho, mas essa checagem
    # cobre a janela entre o item expirar e o TTL de fato varrer ele
    expires_at = item.get("expires_at")
    if expires_at is not None and int(expires_at) < int(time.time()):
        return None
    return item


def login_url(phone):
    return f"{FRONTEND_LOGIN_URL}/login?phone={phone}"


def login_link_message(phone):
    return (
        "Olá! Para eu poder consultar seus dados, primeiro vincule seu WhatsApp "
        "à sua matrícula:\n" + login_url(phone)
    )


def call_agent(message, phone, token):
    payload = {"message": message, "phone": phone, "token": token, "session_id": phone}
    data = json.dumps(payload).encode("utf-8")

    try:
        request = urllib.request.Request(
            AGENT_CHAT_URL,
            data=data,
            method="POST",
            headers={"Content-Type": "application/json"},
        )
        with urllib.request.urlopen(request, timeout=70) as response:
            response_body = response.read().decode("utf-8")
    except urllib.error.HTTPError as exc:
        print(f"Agente respondeu com erro HTTP {exc.code}: {exc.read().decode('utf-8', 'ignore')}")
        return "O assistente está indisponível no momento. Tenta de novo em instantes."
    except (urllib.error.URLError, ValueError) as exc:
        print(f"Não consegui alcançar o agente ({AGENT_CHAT_URL}): {exc}")
        return "O assistente está indisponível no momento. Tenta de novo em instantes."

    try:
        parsed = json.loads(response_body)
    except json.JSONDecodeError:
        print(f"Resposta do agente não é JSON válido: {response_body[:300]}")
        return DEFAULT_AGENT_REPLY

    return extract_agent_text(parsed)


def extract_agent_text(parsed):
    try:
        return parsed["response"]["message"]["content"][0]["text"]
    except (KeyError, IndexError, TypeError):
        pass

    response_value = parsed.get("response")
    if isinstance(response_value, str):
        return response_value

    for key in ("answer", "message", "text"):
        value = parsed.get(key)
        if isinstance(value, str):
            return value

    return DEFAULT_AGENT_REPLY


def send_whatsapp_message(phone, instance, text):
    url = f"{EVOLUTION_BASE_URL}/message/sendText/{instance}"
    payload = {"number": phone, "text": text}
    data = json.dumps(payload).encode("utf-8")

    try:
        request = urllib.request.Request(
            url,
            data=data,
            method="POST",
            headers={"Content-Type": "application/json", "apikey": EVOLUTION_API_KEY},
        )
        with urllib.request.urlopen(request, timeout=15) as response:
            response.read()
    except urllib.error.HTTPError as exc:
        print(f"Evolution API respondeu com erro HTTP {exc.code}: {exc.read().decode('utf-8', 'ignore')}")
    except (urllib.error.URLError, ValueError) as exc:
        print(f"Não consegui alcançar a Evolution API ({url}): {exc}")