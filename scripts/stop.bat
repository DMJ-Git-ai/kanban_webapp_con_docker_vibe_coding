@echo off
REM Project Management MVP - Stop Script for Windows
REM This script stops the Docker container

echo ============================================
echo Project Management MVP - Stopping
echo ============================================
echo.

REM Check if Docker is installed
docker --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Docker is not installed or not in PATH
    exit /b 1
)

echo Stopping and removing container...
docker-compose down

if errorlevel 1 (
    echo ERROR: Docker compose down failed
    exit /b 1
)

echo.
echo ============================================
echo Container stopped successfully!
echo ============================================
echo.

exit /b 0
