# Multi-stage build for Project Management MVP
# Stage 1: Build Next.js frontend
FROM node:22-alpine AS frontend-builder

WORKDIR /frontend

# Copy frontend source
COPY frontend/package*.json ./

# Install dependencies
RUN npm ci

# Copy rest of frontend source
COPY frontend/ .

# Build Next.js with static export
RUN npm run build

# Stage 2: Run backend with frontend assets
FROM python:3.12-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy backend code
COPY backend/ ./backend/

# Copy built frontend from stage 1
COPY --from=frontend-builder /frontend/out ./frontend/out

# Install Python dependencies using uv (faster than pip)
RUN pip install --no-cache-dir uv && \
    uv pip install --no-cache-dir --system -r ./backend/requirements.txt

# Expose port
EXPOSE 8000

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:8000/api/test || exit 1

# Run backend server
CMD ["python", "-m", "uvicorn", "backend.main:app", "--host", "0.0.0.0", "--port", "8000"]
