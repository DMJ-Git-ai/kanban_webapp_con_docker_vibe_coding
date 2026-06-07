@echo off
REM Build script for Project Management MVP
REM Builds the Next.js frontend for static export

setlocal enabledelayedexpansion

echo Building Next.js frontend for static export...

REM Get the directory where this script is located
set SCRIPT_DIR=%~dp0
cd /d "%SCRIPT_DIR%..\frontend"

REM Check if node_modules exists
if not exist "node_modules" (
    echo Installing dependencies...
    call npm install
    if !errorlevel! neq 0 (
        echo npm install failed
        exit /b 1
    )
)

REM Build Next.js with static export
call npm run build
if !errorlevel! neq 0 (
    echo npm run build failed
    exit /b 1
)

echo Frontend build complete. Output in frontend\out\
