#!/bin/bash
# Project Management MVP - Start Script for Linux/Mac
# This script builds and starts the Docker container

set -e

echo "============================================"
echo "Project Management MVP - Starting"
echo "============================================"
echo ""

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "ERROR: Docker is not installed"
    echo "Please install Docker from https://www.docker.com"
    exit 1
fi

# Check if docker-compose is installed
if ! command -v docker-compose &> /dev/null; then
    echo "ERROR: docker-compose is not installed"
    echo "Please install Docker Compose from https://docs.docker.com/compose/install/"
    exit 1
fi

# Check if .env file exists
if [ ! -f ".env" ]; then
    echo "WARNING: .env file not found"
    echo "Please create .env with OPENROUTER_API_KEY"
    echo ""
fi

echo "Building Docker image..."
docker build -t pm-app .

echo ""
echo "Starting container with docker-compose..."
docker-compose up -d

echo ""
echo "============================================"
echo "Container started successfully!"
echo "============================================"
echo ""
echo "Frontend + Backend available at:"
echo "  http://localhost:8000"
echo ""
echo "API Test endpoint:"
echo "  http://localhost:8000/api/test"
echo ""
echo "API Documentation (Swagger):"
echo "  http://localhost:8000/docs"
echo ""
echo "To stop the container, run: ./scripts/stop.sh"
echo "============================================"
echo ""

# Try to open browser if possible
if command -v xdg-open &> /dev/null; then
    xdg-open http://localhost:8000
elif command -v open &> /dev/null; then
    open http://localhost:8000
fi

exit 0
