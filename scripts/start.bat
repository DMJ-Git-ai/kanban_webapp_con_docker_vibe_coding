@echo off
REM Project Management MVP - Start Script for Windows
REM This script builds and starts the Docker container

setlocal enabledelayedexpansion

echo ============================================
echo Project Management MVP - Starting
echo ============================================
echo.

REM Check if Docker is installed
docker --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Docker is not installed or not in PATH
    echo Please install Docker Desktop from https://www.docker.com/products/docker-desktop
    exit /b 1
)

REM Check if .env file exists
if not exist ".env" (
    echo WARNING: .env file not found
    echo Please create .env with OPENROUTER_API_KEY
    echo.
)

echo Building Docker image...
docker build -t pm-app .
if errorlevel 1 (
    echo ERROR: Docker build failed
    exit /b 1
)

echo.
echo Starting container with docker-compose...
docker-compose up -d

if errorlevel 1 (
    echo ERROR: Docker compose failed
    exit /b 1
)

echo.
echo ============================================
echo Container started successfully!
echo ============================================
echo.
echo Frontend + Backend available at:
echo   http://localhost:8000
echo.
echo API Test endpoint:
echo   http://localhost:8000/api/test
echo.
echo API Documentation (Swagger):
echo   http://localhost:8000/docs
echo.
echo To stop the container, run: scripts\stop.bat
echo ============================================
echo.

timeout /t 3 /nobreak

REM Open browser
start http://localhost:8000

exit /b 0
