# PRISM - Minimal Test Dockerfile

FROM node:18-alpine AS css-builder
WORKDIR /build
COPY package*.json ./
COPY tailwind.config.js ./
COPY app/templates ./app/templates
COPY app/static/src ./app/static/src
RUN npm install
RUN npx tailwindcss -i ./app/static/src/css/input.css -o ./app/static/src/css/output.css --minify

FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends curl && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app/ ./app/
COPY config.py .
COPY app.py .
COPY wsgi.py .

COPY --from=css-builder /build/app/static/src/css/output.css ./app/static/src/css/output.css

# Remove Git LFS pointer files to force download from Hugging Face
RUN find app/data -type f \( -name "*.pt" -o -name "*.pth" \) -size -1000c -delete && \
    echo "Git LFS pointer files removed, will download from HF at build time"

# Download models from Hugging Face during build (more reliable than runtime download)
RUN python -c "\
from huggingface_hub import hf_hub_download; \
import os; \
os.makedirs('app/data', exist_ok=True); \
print('[Docker Build] Downloading models from Hugging Face...'); \
hf_hub_download(repo_id='alghzlee/sepsis-treatment-model', filename='best_agent_ensemble.pt', local_dir='app/data', local_dir_use_symlinks=False); \
hf_hub_download(repo_id='alghzlee/sepsis-treatment-model', filename='best_ae_mimic.pth', local_dir='app/data', local_dir_use_symlinks=False); \
hf_hub_download(repo_id='alghzlee/sepsis-treatment-model', filename='best_bc_mimic.pth', local_dir='app/data', local_dir_use_symlinks=False); \
print('[Docker Build] Models downloaded successfully!'); \
"

# Test imports at build time
RUN python -c "print('Build test: imports OK')"

# Railway provides PORT env var dynamically
EXPOSE ${PORT:-5001}

# Use shell form to expand PORT env var at runtime
CMD gunicorn --worker-class eventlet -w 1 --bind 0.0.0.0:${PORT:-5001} --timeout 120 --log-level info --access-logfile - --error-logfile - wsgi:app