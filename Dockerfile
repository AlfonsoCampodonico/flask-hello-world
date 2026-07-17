FROM python:3.12-slim

WORKDIR /code

# Install dependencies first so this layer is cached between code changes
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app ./app

# Cloud platforms inject the port via $PORT; default to 8000 locally
ENV PORT=8000
EXPOSE 8000

CMD ["sh", "-c", "gunicorn app.main:app --bind 0.0.0.0:${PORT}"]
