#!/bin/bash
# Build script for Project Management MVP
# Builds the Next.js frontend for static export

set -e

echo "Building Next.js frontend for static export..."
cd "$(dirname "$0")/../frontend"

# Install dependencies if node_modules doesn't exist
if [ ! -d "node_modules" ]; then
    echo "Installing dependencies..."
    npm install
fi

# Build Next.js with static export
npm run build

echo "Frontend build complete. Output in frontend/out/"
