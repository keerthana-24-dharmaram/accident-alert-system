#!/bin/bash
# Container entry point: demo data on first start, then the API on Render's $PORT.
set -e
mkdir -p "$DATA_DIR"
export DATABASE_URL="sqlite:///$DATA_DIR/app.db"
export STORAGE_DIR="$DATA_DIR/storage"
export DETECTOR_BACKEND="${DETECTOR_BACKEND:-motion}"
export CORS_ORIGINS="${CORS_ORIGINS:-*}"
# Set JWT_SECRET as an environment variable on Render to keep users signed in across restarts.
export JWT_SECRET="${JWT_SECRET:-$(python -c 'import secrets; print(secrets.token_hex(32))')}"
cd /app/backend
python seed.py
exec python -m uvicorn app.main:app --host 0.0.0.0 --port "${PORT:-10000}" --proxy-headers --forwarded-allow-ips="*"
