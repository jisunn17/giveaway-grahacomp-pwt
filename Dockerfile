FROM python:3.11-slim

WORKDIR /app

# Install system dependencies (curl untuk TikTok API)
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Railway injects $PORT automatically
CMD gunicorn app:app --bind 0.0.0.0:$PORT --workers 2 --timeout 120
