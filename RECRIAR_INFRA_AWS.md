# Como recriar a infraestrutura AWS do Agente Acadêmico

Este documento descreve o ambiente que rodou em produção até **03/12/2026**, quando foi
desligado após a entrega do projeto, e o passo a passo para recriá-lo do zero numa conta
AWS. Todos os recursos ficavam em **`us-east-1`**.

> Nos comandos, troque `<ACCOUNT_ID>` pelo ID da conta nova. Os valores entre `<...>`
> são escolhas suas. Os segredos (senhas, chaves) **não** estão aqui: gere novos.

---

## 1. Visão geral

```
Aluno no WhatsApp
   │
   ▼
Evolution API (EC2 t3.small + Docker, porta 8080, IP elástico)
   │  POST /webhook/whatsapp  (header X-Webhook-Secret, IP na allowlist)
   ▼
ALB agente-academico-alb (HTTP :80)
   ├─ /chat      → ECS agente-strands-service  (agente Strands, Bedrock)
   └─ (default)  → ECS agente-academico-service (esta API FastAPI)
                       │
                       ├─ RDS MySQL agente-academico-db (schema tcc_universidade)
                       ├─ DynamoDB Unifor-users (telefone → matrícula/token)
                       └─ SQS whatsapp-messages
                              │
                              ▼
                     Lambda agente-whatsapp-router
                       ├─ lê a sessão no DynamoDB
                       ├─ chama o agente em http://<ALB>/chat
                       └─ responde via Evolution API

Agente Strands → Bedrock (Claude Haiku 4.5 / Sonnet 4.6) + Knowledge Base
                 (embeddings Titan, vetores no Pinecone, PDFs no S3 moemia-kb)

Frontend (Vercel): https://front-api-unifor-tcc.vercel.app
```

### Inventário do que existia

| Tipo | Nome | Configuração |
|---|---|---|
| VPC | VPC default (`172.31.0.0/16`) | subnets públicas, sem NAT |
| ECS cluster | `agente-academico-cluster` | Fargate |
| ECS service | `agente-academico-service` | task `agente-academico-api`, 0.5 vCPU / 1 GB, 1 task, IP público |
| ECS service | `agente-strands-service` | task `agente-strands`, 0.25 vCPU / 0.5 GB, 1 task, IP público |
| ECR | `agente-academico-api`, `agente-strands` | imagens Docker |
| ALB | `agente-academico-alb` | listener HTTP 80; regra `/chat` → strands; default → API |
| Target groups | `agente-academico-tg`, `agente-strands-tg` | tipo `ip`, porta 8000, health check `/` → 200 |
| RDS | `agente-academico-db` | MySQL 8.4, db.t3.micro, 20 GB gp3, público, usuário `admin`, DB `tcc_universidade`, subnet group `agente-academico-subnets` |
| DynamoDB | `Unifor-users` | PK `phone` (S), on-demand, TTL em `expires_at` |
| SQS | `whatsapp-messages` | Standard, visibility 180 s, retenção 4 dias |
| Lambda | `agente-whatsapp-router` | Python 3.13, 256 MB, timeout 90 s, trigger SQS com batch 1 |
| EC2 | `evolution-api` | t3.small, Amazon Linux 2023, 20 GB gp3, IP elástico, role SSM |
| Secrets Manager | `agente-academico/database-url`, `agente-academico/secret-key`, `agente-academico/webhook-secret`, `pinecone-key` | |
| SSM Parameter Store | `/agente-strands/student-token`, `/agente-strands/langfuse-secret-key` | SecureString |
| Bedrock KB | `moemia-strands-kb` | Titan Embed Text v1, vetor no Pinecone, fonte S3 `moemia-kb` |
| S3 | `moemia-kb` | 3 PDFs da UNIFOR (CampusInfra, CursosAcadêmicos, ServicosSuporte) |
| CloudWatch Logs | `/ecs/agente-academico-api`, `/ecs/agente-strands`, `/aws/lambda/agente-whatsapp-router` | |
| IAM | 7 roles e o usuário `github-actions-agente` | detalhes na seção 4 |
| Budgets | `tcc-agente-academico-mensal` | US$ 30/mês, alertas por e-mail |

### Backup local feito antes do desligamento

Pasta `../backup-aws-2026-12-03/`, fora do repositório e sem commit:

- `kb/`: os 3 PDFs da knowledge base
- `lambda/`: código da Lambda `agente-whatsapp-router` (`src/lambda_function.py`)
- `ecs/`: task definitions completas da API e do agente Strands
- `iam/`: policy do usuário de deploy do GitHub Actions

O código da Lambda também está em [lambda_function.py](lambda_function.py). O script de boot
da Evolution API ficava em `evolution-user-data.sh`, que está no `.gitignore` porque tinha
senhas. A versão sem segredos está na seção 9.

---

## 2. Pré-requisitos

- AWS CLI v2 configurado na conta nova, com um usuário administrador
- Docker
- Cliente MySQL (`mysql`)
- Conta no **Pinecone**, com um índice de 1536 dimensões (Titan v1), métrica cosine
- Conta no **Langfuse**, opcional, para tracing do agente
- Acesso ao modelo no Bedrock (console → Bedrock → *Model access*): Claude Haiku 4.5,
  Claude Sonnet 4.6 e Titan Embeddings G1 - Text

```bash
export AWS_REGION=us-east-1
export ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
export VPC_ID=$(aws ec2 describe-vpcs --filters Name=is-default,Values=true --query "Vpcs[0].VpcId" --output text)
export SUBNETS=$(aws ec2 describe-subnets --filters Name=vpc-id,Values=$VPC_ID --query "Subnets[0:2].SubnetId" --output text)
SUBNET_A=$(echo $SUBNETS | cut -d' ' -f1); SUBNET_B=$(echo $SUBNETS | cut -d' ' -f2)
```

---

## 3. Security groups

```bash
SG_ALB=$(aws ec2 create-security-group --group-name agente-academico-alb --description "ALB" --vpc-id $VPC_ID --query GroupId --output text)
SG_ECS=$(aws ec2 create-security-group --group-name agente-academico-ecs --description "API ECS" --vpc-id $VPC_ID --query GroupId --output text)
SG_STR=$(aws ec2 create-security-group --group-name agente-strands-ecs --description "Strands ECS" --vpc-id $VPC_ID --query GroupId --output text)
SG_RDS=$(aws ec2 create-security-group --group-name agente-academico-rds --description "RDS" --vpc-id $VPC_ID --query GroupId --output text)
SG_EVO=$(aws ec2 create-security-group --group-name evolution-api-sg --description "Evolution API" --vpc-id $VPC_ID --query GroupId --output text)

aws ec2 authorize-security-group-ingress --group-id $SG_ALB --protocol tcp --port 80   --cidr 0.0.0.0/0
aws ec2 authorize-security-group-ingress --group-id $SG_ECS --protocol tcp --port 8000 --source-group $SG_ALB
aws ec2 authorize-security-group-ingress --group-id $SG_STR --protocol tcp --port 8000 --source-group $SG_ALB
aws ec2 authorize-security-group-ingress --group-id $SG_RDS --protocol tcp --port 3306 --source-group $SG_ECS
aws ec2 authorize-security-group-ingress --group-id $SG_RDS --protocol tcp --port 3306 --cidr <SEU_IP>/32   # para rodar migrations/carga
aws ec2 authorize-security-group-ingress --group-id $SG_EVO --protocol tcp --port 8080 --cidr 0.0.0.0/0
```

> Melhoria possível: restringir a porta 8080 da Evolution ao seu IP e aos IPs da Lambda (a
> Lambda fora de VPC não tem IP fixo, então no original ficou aberta).

---

## 4. IAM

Trust policies:

```bash
cat > ecs-trust.json <<'EOF'
{"Version":"2012-10-17","Statement":[{"Effect":"Allow","Principal":{"Service":"ecs-tasks.amazonaws.com"},"Action":"sts:AssumeRole"}]}
EOF
cat > lambda-trust.json <<'EOF'
{"Version":"2012-10-17","Statement":[{"Effect":"Allow","Principal":{"Service":"lambda.amazonaws.com"},"Action":"sts:AssumeRole"}]}
EOF
cat > ec2-trust.json <<'EOF'
{"Version":"2012-10-17","Statement":[{"Effect":"Allow","Principal":{"Service":"ec2.amazonaws.com"},"Action":"sts:AssumeRole"}]}
EOF
```

| Role | Trust | Policies |
|---|---|---|
| `agente-academico-execution-role` | ecs-tasks | `AmazonECSTaskExecutionRolePolicy` + inline `secretsmanager:GetSecretValue` em `agente-academico/*` |
| `agente-academico-task-role` | ecs-tasks | inline: `dynamodb:GetItem/PutItem/DeleteItem/Scan` em `Unifor-users`; `sqs:SendMessage` em `whatsapp-messages` |
| `agente-strands-execution-role` | ecs-tasks | `AmazonECSTaskExecutionRolePolicy` + inline `ssm:GetParameters` em `parameter/agente-strands/*` |
| `agente-strands-task-role` | ecs-tasks | inline: `bedrock:InvokeModel`, `bedrock:InvokeModelWithResponseStream` em `foundation-model/anthropic.*` e `inference-profile/us.anthropic.*`; `bedrock:Retrieve` em `knowledge-base/*` |
| `agente-lambda-router-role` | lambda | `AWSLambdaBasicExecutionRole`, `AWSLambdaSQSQueueExecutionRole` + inline `dynamodb:GetItem` em `Unifor-users` |
| `evolution-ec2-ssm-role` (+ instance profile `evolution-ec2-ssm-profile`) | ec2 | `AmazonSSMManagedInstanceCore` |
| `AmazonBedrockExecutionRoleForKnowledgeBase_*` | — | criada automaticamente pelo console do Bedrock |

Exemplo, para a role de execução da API:

```bash
aws iam create-role --role-name agente-academico-execution-role --assume-role-policy-document file://ecs-trust.json
aws iam attach-role-policy --role-name agente-academico-execution-role \
  --policy-arn arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy
aws iam put-role-policy --role-name agente-academico-execution-role --policy-name secrets-access --policy-document '{
  "Version":"2012-10-17","Statement":[{"Effect":"Allow","Action":"secretsmanager:GetSecretValue",
  "Resource":"arn:aws:secretsmanager:us-east-1:'$ACCOUNT_ID':secret:agente-academico/*"}]}'

aws iam create-role --role-name agente-academico-task-role --assume-role-policy-document file://ecs-trust.json
aws iam put-role-policy --role-name agente-academico-task-role --policy-name app-permissions --policy-document '{
  "Version":"2012-10-17","Statement":[
   {"Effect":"Allow","Action":["dynamodb:GetItem","dynamodb:PutItem","dynamodb:DeleteItem","dynamodb:Scan"],
    "Resource":"arn:aws:dynamodb:us-east-1:'$ACCOUNT_ID':table/Unifor-users"},
   {"Effect":"Allow","Action":"sqs:SendMessage","Resource":"arn:aws:sqs:us-east-1:'$ACCOUNT_ID':whatsapp-messages"}]}'
```

As outras roles seguem o mesmo padrão, com as policies da tabela.

**Deploy pelo GitHub Actions (repositório do agente Strands):** usuário IAM
`github-actions-agente` com a policy inline `deploy-agente`: push no ECR `agente-strands`,
`ecs:RegisterTaskDefinition/DescribeTaskDefinition`, `ecs:UpdateService/DescribeServices` no
`agente-strands-service` e `iam:PassRole` das duas roles do strands. Crie uma access key e
coloque nos secrets do repositório.

---

## 5. Dados: RDS, DynamoDB, SQS e segredos

### RDS MySQL

```bash
aws rds create-db-subnet-group --db-subnet-group-name agente-academico-subnets \
  --db-subnet-group-description "agente academico" --subnet-ids $SUBNET_A $SUBNET_B

aws rds create-db-instance --db-instance-identifier agente-academico-db \
  --engine mysql --engine-version 8.4 --db-instance-class db.t3.micro \
  --allocated-storage 20 --storage-type gp3 \
  --master-username admin --master-user-password '<SENHA_FORTE>' \
  --db-name tcc_universidade --db-subnet-group-name agente-academico-subnets \
  --vpc-security-group-ids $SG_RDS --publicly-accessible --backup-retention-period 1

aws rds wait db-instance-available --db-instance-identifier agente-academico-db
RDS_HOST=$(aws rds describe-db-instances --db-instance-identifier agente-academico-db --query "DBInstances[0].Endpoint.Address" --output text)
```

Crie as tabelas com o Alembic, a partir da raiz do repositório:

```bash
DATABASE_URL="mysql+pymysql://admin:<SENHA>@$RDS_HOST:3306/tcc_universidade" alembic upgrade head
```

Os dados dos alunos **não precisam de carga**: a API raspa o portal UNIFOR Online e popula
o banco no primeiro login de cada aluno. O modelo está em [schema-novo-banco.md](schema-novo-banco.md).

### DynamoDB

```bash
aws dynamodb create-table --table-name Unifor-users \
  --attribute-definitions AttributeName=phone,AttributeType=S \
  --key-schema AttributeName=phone,KeyType=HASH --billing-mode PAY_PER_REQUEST
aws dynamodb wait table-exists --table-name Unifor-users
aws dynamodb update-time-to-live --table-name Unifor-users \
  --time-to-live-specification "Enabled=true,AttributeName=expires_at"
```

### SQS

```bash
aws sqs create-queue --queue-name whatsapp-messages \
  --attributes VisibilityTimeout=180,MessageRetentionPeriod=345600
```

A visibilidade de 180 s precisa ser maior que o timeout da Lambda (90 s).

### Segredos

```bash
WEBHOOK_SECRET=$(openssl rand -hex 24)
aws secretsmanager create-secret --name agente-academico/database-url \
  --secret-string "mysql+pymysql://admin:<SENHA>@$RDS_HOST:3306/tcc_universidade"
aws secretsmanager create-secret --name agente-academico/secret-key --secret-string "$(openssl rand -hex 32)"
aws secretsmanager create-secret --name agente-academico/webhook-secret --secret-string "$WEBHOOK_SECRET"

aws ssm put-parameter --name /agente-strands/student-token --type SecureString --value '<TOKEN>'
aws ssm put-parameter --name /agente-strands/langfuse-secret-key --type SecureString --value '<LANGFUSE_SECRET>'
```

---

## 6. Evolution API (EC2)

```bash
aws iam create-role --role-name evolution-ec2-ssm-role --assume-role-policy-document file://ec2-trust.json
aws iam attach-role-policy --role-name evolution-ec2-ssm-role --policy-arn arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore
aws iam create-instance-profile --instance-profile-name evolution-ec2-ssm-profile
aws iam add-role-to-instance-profile --instance-profile-name evolution-ec2-ssm-profile --role-name evolution-ec2-ssm-role

AMI=$(aws ssm get-parameter --name /aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64 --query Parameter.Value --output text)
INSTANCE_ID=$(aws ec2 run-instances --image-id $AMI --instance-type t3.small \
  --security-group-ids $SG_EVO --subnet-id $SUBNET_A \
  --iam-instance-profile Name=evolution-ec2-ssm-profile \
  --block-device-mappings '[{"DeviceName":"/dev/xvda","Ebs":{"VolumeSize":20,"VolumeType":"gp3"}}]' \
  --user-data file://evolution-user-data.sh \
  --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=evolution-api}]' \
  --query "Instances[0].InstanceId" --output text)

EIP_ALLOC=$(aws ec2 allocate-address --query AllocationId --output text)
aws ec2 associate-address --instance-id $INSTANCE_ID --allocation-id $EIP_ALLOC
EVO_IP=$(aws ec2 describe-addresses --allocation-ids $EIP_ALLOC --query "Addresses[0].PublicIp" --output text)
```

O `evolution-user-data.sh` está na seção 9. Sem par de chaves SSH: o acesso à máquina é pelo
**SSM Session Manager** (`aws ssm start-session --target $INSTANCE_ID`).

---

## 7. ECR, ALB e ECS

### ECR e imagens

```bash
aws ecr create-repository --repository-name agente-academico-api
aws ecr create-repository --repository-name agente-strands
aws ecr get-login-password | docker login --username AWS --password-stdin $ACCOUNT_ID.dkr.ecr.us-east-1.amazonaws.com

# na raiz deste repositório
docker build -t $ACCOUNT_ID.dkr.ecr.us-east-1.amazonaws.com/agente-academico-api:latest .
docker push $ACCOUNT_ID.dkr.ecr.us-east-1.amazonaws.com/agente-academico-api:latest
# no repositório do agente Strands: mesmo processo com a tag agente-strands:<sha>
```

### ALB e target groups

```bash
ALB_ARN=$(aws elbv2 create-load-balancer --name agente-academico-alb --type application \
  --subnets $SUBNET_A $SUBNET_B --security-groups $SG_ALB --query "LoadBalancers[0].LoadBalancerArn" --output text)
ALB_DNS=$(aws elbv2 describe-load-balancers --load-balancer-arns $ALB_ARN --query "LoadBalancers[0].DNSName" --output text)

TG_API=$(aws elbv2 create-target-group --name agente-academico-tg --protocol HTTP --port 8000 \
  --vpc-id $VPC_ID --target-type ip --health-check-path / --matcher HttpCode=200 \
  --query "TargetGroups[0].TargetGroupArn" --output text)
TG_STR=$(aws elbv2 create-target-group --name agente-strands-tg --protocol HTTP --port 8000 \
  --vpc-id $VPC_ID --target-type ip --health-check-path / --matcher HttpCode=200 \
  --query "TargetGroups[0].TargetGroupArn" --output text)

LISTENER=$(aws elbv2 create-listener --load-balancer-arn $ALB_ARN --protocol HTTP --port 80 \
  --default-actions Type=forward,TargetGroupArn=$TG_API --query "Listeners[0].ListenerArn" --output text)
aws elbv2 create-rule --listener-arn $LISTENER --priority 10 \
  --conditions Field=path-pattern,Values=/chat --actions Type=forward,TargetGroupArn=$TG_STR
```

### Task definitions

Use o [taskdef.json](taskdef.json) deste repositório como base para a API. Troque
`977055027773` por `$ACCOUNT_ID` e os sufixos dos ARNs dos segredos pelos da conta nova.

Ambiente da API (`agente-academico-api`, 512 CPU / 1024 MB, porta 8000):

| Variável | Valor |
|---|---|
| `ALGORITHM` | `HS256` |
| `ACCESS_TOKEN_EXPIRE_MINUTES` | `1440` |
| `SQS_QUEUE_URL` | `https://sqs.us-east-1.amazonaws.com/<ACCOUNT_ID>/whatsapp-messages` |
| `AWS_REGION` | `us-east-1` |
| `DYNAMODB_TABLE_NAME` | `Unifor-users` |
| `FRONTEND_ORIGIN` | `https://front-api-unifor-tcc.vercel.app` |
| `WEBHOOK_IPS_PERMITIDOS` | `$EVO_IP` (IP elástico da Evolution) |
| `DATABASE_URL`, `SECRET_KEY`, `WEBHOOK_SECRET` | `secrets` → Secrets Manager |

Ambiente do agente (`agente-strands`, 256 CPU / 512 MB, porta 8000):

| Variável | Valor |
|---|---|
| `AWS_REGION` | `us-east-1` |
| `BASE_URL_API` | `http://$ALB_DNS/` |
| `KNOWLEDGE_BASE_ID` | ID da KB criada na seção 8 |
| `MODEL_ID_SIMPLE` | `us.anthropic.claude-haiku-4-5-20251001-v1:0` |
| `MODEL_ID_COMPLEX` | `us.anthropic.claude-sonnet-4-6` |
| `ROUTER_ENABLED` | `true` |
| `MAX_SESSIONS` | `500` |
| `SESSION_TTL_SECONDS` | `1800` |
| `WINDOW_MAX_MESSAGES` | `40` |
| `LANGFUSE_BASE_URL` | `https://us.cloud.langfuse.com` |
| `LANGFUSE_PUBLIC_KEY` | chave pública do projeto no Langfuse |
| `LANGFUSE_TRACING_ENVIRONMENT` | `prod` |
| `STUDENT_TOKEN`, `LANGFUSE_SECRET_KEY` | `secrets` → SSM `/agente-strands/*` |

Os dois usam log driver `awslogs` (grupos `/ecs/agente-academico-api` e `/ecs/agente-strands`,
prefixo `ecs`). Crie os grupos antes: `aws logs create-log-group --log-group-name /ecs/agente-academico-api`.

```bash
aws ecs register-task-definition --cli-input-json file://taskdef.json
aws ecs register-task-definition --cli-input-json file://taskdef-strands.json
```

### Cluster e services

```bash
aws ecs create-cluster --cluster-name agente-academico-cluster

aws ecs create-service --cluster agente-academico-cluster --service-name agente-academico-service \
  --task-definition agente-academico-api --desired-count 1 --launch-type FARGATE \
  --network-configuration "awsvpcConfiguration={subnets=[$SUBNET_A,$SUBNET_B],securityGroups=[$SG_ECS],assignPublicIp=ENABLED}" \
  --load-balancers targetGroupArn=$TG_API,containerName=agente-academico-api,containerPort=8000

aws ecs create-service --cluster agente-academico-cluster --service-name agente-strands-service \
  --task-definition agente-strands --desired-count 1 --launch-type FARGATE \
  --network-configuration "awsvpcConfiguration={subnets=[$SUBNET_A,$SUBNET_B],securityGroups=[$SG_STR],assignPublicIp=ENABLED}" \
  --load-balancers targetGroupArn=$TG_STR,containerName=agente-strands,containerPort=8000
```

`assignPublicIp=ENABLED` é necessário porque não há NAT Gateway: é assim que as tasks puxam a
imagem do ECR e acessam o portal UNIFOR.

---

## 8. Bedrock Knowledge Base

1. `aws s3 mb s3://<nome-do-bucket>` e envie os PDFs de `backup-aws-2026-12-03/kb/`
2. Crie um secret no Secrets Manager com a API key do Pinecone, no formato `{"apiKey":"<KEY>"}`
3. Console → Bedrock → *Knowledge bases* → *Create* → *Knowledge base with vector store*:
   - Data source: S3, o bucket acima
   - Embeddings: **Titan Embeddings G1 - Text** (`amazon.titan-embed-text-v1`)
   - Vector store: **Pinecone**, com o endpoint do índice, o secret do passo 2, text field
     `text` e metadata field `metadata`
4. Depois de criada, clique em **Sync** no data source
5. Use o ID da KB em `KNOWLEDGE_BASE_ID` do agente Strands

---

## 9. Lambda roteadora

```bash
aws iam create-role --role-name agente-lambda-router-role --assume-role-policy-document file://lambda-trust.json
aws iam attach-role-policy --role-name agente-lambda-router-role --policy-arn arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole
aws iam attach-role-policy --role-name agente-lambda-router-role --policy-arn arn:aws:iam::aws:policy/service-role/AWSLambdaSQSQueueExecutionRole
aws iam put-role-policy --role-name agente-lambda-router-role --policy-name dynamo-read --policy-document '{
  "Version":"2012-10-17","Statement":[{"Effect":"Allow","Action":"dynamodb:GetItem",
  "Resource":"arn:aws:dynamodb:us-east-1:'$ACCOUNT_ID':table/Unifor-users"}]}'

zip lambda_function.zip lambda_function.py
aws lambda create-function --function-name agente-whatsapp-router --runtime python3.13 \
  --handler lambda_function.lambda_handler --zip-file fileb://lambda_function.zip \
  --role arn:aws:iam::$ACCOUNT_ID:role/agente-lambda-router-role --timeout 90 --memory-size 256 \
  --environment "Variables={DYNAMODB_TABLE_NAME=Unifor-users,AGENT_CHAT_URL=http://$ALB_DNS/chat,EVOLUTION_BASE_URL=http://$EVO_IP:8080,EVOLUTION_API_KEY=<AUTHENTICATION_API_KEY da Evolution>,FRONTEND_LOGIN_URL=https://front-api-unifor-tcc.vercel.app}"

aws lambda create-event-source-mapping --function-name agente-whatsapp-router \
  --event-source-arn arn:aws:sqs:us-east-1:$ACCOUNT_ID:whatsapp-messages --batch-size 1
```

### `evolution-user-data.sh` (sem segredos)

Gere os valores com `openssl rand -hex 16` antes de usar.

```bash
#!/bin/bash
dnf update -y
dnf install -y docker
systemctl enable --now docker
curl -SL https://github.com/docker/compose/releases/latest/download/docker-compose-linux-x86_64 -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

mkdir -p /opt/evolution
cat > /opt/evolution/docker-compose.yml << 'COMPOSE_EOF'
services:
  evolution-api:
    image: evoapicloud/evolution-api:v2.3.7
    restart: always
    ports: ["8080:8080"]
    environment:
      AUTHENTICATION_API_KEY: "<EVOLUTION_API_KEY>"
      DATABASE_ENABLED: "true"
      DATABASE_PROVIDER: "postgresql"
      DATABASE_CONNECTION_URI: "postgresql://evolution:<PG_SENHA>@postgres:5432/evolution"
      CACHE_REDIS_ENABLED: "true"
      CACHE_REDIS_URI: "redis://redis:6379"
      CACHE_REDIS_SAVE_INSTANCES: "true"
      CACHE_LOCAL_ENABLED: "false"
    volumes: [evolution_instances:/evolution/instances]
    depends_on: [postgres, redis]
  postgres:
    image: postgres:17
    restart: always
    environment:
      POSTGRES_USER: evolution
      POSTGRES_PASSWORD: "<PG_SENHA>"
      POSTGRES_DB: evolution
    volumes: [postgres_data:/var/lib/postgresql/data]
  redis:
    image: redis:8
    restart: always
    volumes: [redis_data:/data]
volumes:
  evolution_instances:
  postgres_data:
  redis_data:
COMPOSE_EOF

cd /opt/evolution
docker-compose up -d
```

---

## 10. Conectar o WhatsApp

Crie a instância na Evolution apontando o webhook para a API:

```bash
curl -X POST "http://$EVO_IP:8080/instance/create" \
  -H "apikey: <EVOLUTION_API_KEY>" -H "Content-Type: application/json" -d '{
  "instanceName": "agente-academico",
  "qrcode": true,
  "integration": "WHATSAPP-BAILEYS",
  "webhook": {
    "url": "http://'$ALB_DNS'/webhook/whatsapp",
    "byEvents": false, "base64": false,
    "headers": {"X-Webhook-Secret": "'$WEBHOOK_SECRET'", "Content-Type": "application/json"},
    "events": ["MESSAGES_UPSERT"]
  }}'
```

Leia o QR code retornado (ou `GET /instance/connect/agente-academico`) com o WhatsApp do
número do bot.

No **frontend (Vercel)**, ajuste `VITE_API_BASE_URL=http://$ALB_DNS`.

---

## 11. Validação

```bash
curl http://$ALB_DNS/                    # healthcheck da API → 200
curl -X POST http://$ALB_DNS/auth/login -H "Content-Type: application/json" \
  -d '{"matricula":"<MATRICULA>","senha":"<SENHA>"}'
aws ecs describe-services --cluster agente-academico-cluster \
  --services agente-academico-service agente-strands-service --query "services[].[serviceName,runningCount]"
aws logs tail /aws/lambda/agente-whatsapp-router --follow   # mande uma mensagem no WhatsApp
```

Fluxo completo: login no frontend → vincular telefone (`POST /whatsapp/session`) → mandar
mensagem pro número do bot → a Lambda responde com a resposta do agente.

---

## 12. Orçamento

```bash
aws budgets create-budget --account-id $ACCOUNT_ID \
  --budget '{"BudgetName":"tcc-agente-academico-mensal","BudgetLimit":{"Amount":"30","Unit":"USD"},"TimeUnit":"MONTHLY","BudgetType":"COST"}' \
  --notifications-with-subscribers '[{"Notification":{"NotificationType":"ACTUAL","ComparisonOperator":"GREATER_THAN","Threshold":80,"ThresholdType":"PERCENTAGE"},"Subscribers":[{"SubscriptionType":"EMAIL","Address":"<SEU_EMAIL>"}]}]'
```

Custo aproximado por mês com tudo ligado: ALB (~US$ 16), 2 tasks Fargate (~US$ 27), RDS
db.t3.micro (~US$ 15), EC2 t3.small (~US$ 15), IPv4 públicos (~US$ 3,60 cada) e uso do
Bedrock.

---

## 13. Ordem de desligamento (referência)

Se for derrubar de novo: services ECS (desired 0 → delete) → cluster → ALB → target groups →
Lambda (event source mapping primeiro) → EC2 → IPs elásticos → RDS → DynamoDB → SQS →
Bedrock KB (data source primeiro) → S3 → ECR → Secrets/SSM → log groups → roles IAM →
security groups.
