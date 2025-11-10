@echo off
title PNDA RSPS Server
color 0A

echo ========================================
echo   PNDA RSPS Server Startup Script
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

echo Compiling server...
call mvn clean package -q
if %errorlevel% neq 0 (
    echo ERROR: Failed to compile server!
    pause
    exit /b 1
)

echo.
echo Starting server...
echo.

REM Run the server JAR
java -Xmx512m -Xms256m -jar target\pnda-rsps-server-1.0.0.jar

pause

