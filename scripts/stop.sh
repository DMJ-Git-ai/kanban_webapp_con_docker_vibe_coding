#!/bin/bash
# Project Management MVP - Stop Script for Linux/Mac
# This script stops the Docker container

set -e

echo "============================================"
echo "Project Management MVP - Stopping"
echo "============================================"
echo ""

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "ERROR: Docker is not installed"
    exit 1
fi

# Check if docker-compose is installed
if ! command -v docker-compose &> /dev/null; then
    echo "ERROR: docker-compose is not installed"
    exit 1
fi

echo "Stopping and removing container..."
docker-compose down

echo ""
echo "============================================"
echo "Container stopped successfully!"
echo "============================================"
echo ""

exit 0
