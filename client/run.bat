@echo off
title PNDA RSPS Client
color 0B

echo ========================================
echo   PNDA RSPS Client Startup Script
echo ========================================
echo.

REM Check if Java is installed
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Java is not installed or not in PATH!
    echo Please install Java JDK 11 or higher.
    pause
    exit /b 1
)

echo Compiling client...
call mvn clean package -q
if %errorlevel% neq 0 (
    echo ERROR: Failed to compile client!
    pause
    exit /b 1
)

echo.
echo Starting client...
echo.

REM Run the client JAR
java -Xmx512m -Xms256m -jar target\pnda-rsps-client-1.0.0.jar

pause

