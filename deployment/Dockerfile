FROM python:3.13.8-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
  build-essential libpq-dev curl python3-dev \
  && rm -rf /var/cache/apt/*

ENV PYTHONDONTWRITEBYTECODE=1 \
  PYTHONUNBUFFERED=1 \
  PIP_NO_CACHE_DIR=1

WORKDIR /app

COPY requirements.txt .

RUN pip install --upgrade pip \
  && pip install -r requirements.txt

COPY src/ /app/src/

CMD ["python3", "-m", "uvicorn", "src.app.main:app", "--host", "0.0.0.0", "--port", "8000"]
