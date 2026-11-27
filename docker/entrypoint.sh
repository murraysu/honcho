#!/bin/sh
set -e

echo "Running database migrations..."
/app/.venv/bin/python scripts/provision_db.py

echo "Starting API server..."
exec /app/.venv/bin/fastapi run --host "${API_HOST:-0.0.0.0}" --workers "${API_WORKERS:-1}" src/main.py
