# ============================================================
# Dockerfile - Agente Universitario API
# Base: Python 3.11 slim
# ============================================================

FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

# Dependencias de sistema necessarias para bcrypt/cryptography/pymysql
RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential \
        libffi-dev \
        default-libmysqlclient-dev \
        pkg-config \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Instala dependencias Python primeiro para aproveitar cache do Docker
COPY requirements.txt .
RUN pip install --upgrade pip && pip install -r requirements.txt

# Copia o codigo da aplicacao
COPY ./app ./app
COPY ./main.py ./main.py

# ECS / ALB usam esta porta
EXPOSE 8000

# Healthcheck para o ECS validar se o container esta vivo
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD python -c "import urllib.request,sys; \
        sys.exit(0) if urllib.request.urlopen('http://localhost:8000/', timeout=3).status==200 else sys.exit(1)" \
    || exit 1

# Sobe o uvicorn ouvindo em todas as interfaces
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
