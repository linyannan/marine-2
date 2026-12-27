# builds from the uploaded zip, so GitHub does not need the folders
FROM python:3.12-slim
WORKDIR /app
COPY thaimarine-web.zip /tmp/app.zip
RUN python -m zipfile -e /tmp/app.zip /tmp/src && cp -r /tmp/src/backend/. /app/ && cp -r /tmp/src/dashboard /app/dashboard && pip install --no-cache-dir -r requirements.txt && rm -rf /tmp/src /tmp/app.zip
ENV DASHBOARD_DIR=/app/dashboard
CMD ["sh", "-c", "alembic upgrade head && uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-8000} --proxy-headers --forwarded-allow-ips='*'"]
