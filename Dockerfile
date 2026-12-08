# syntax=docker/dockerfile:1

FROM node:22-alpine AS frontend-builder
WORKDIR /frontend
COPY frontend/package.json frontend/package-lock.json ./
RUN npm ci
COPY frontend/ ./
RUN npm run build

FROM python:3.12-slim
WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

COPY requirements-api.txt ./
RUN pip install --no-cache-dir -r requirements-api.txt

COPY config.py api.py ./
COPY src/ ./src/
COPY data/advisory_db.json data/icar_agri_knowledge_base.json ./data/
COPY models/fasal_rakshak_model.pth ./models/
COPY --from=frontend-builder /frontend/dist ./frontend_dist

RUN mkdir -p /app/assets/inworld_audio

EXPOSE 8000
CMD ["sh", "-c", "uvicorn api:app --host 0.0.0.0 --port ${PORT:-8000}"]
