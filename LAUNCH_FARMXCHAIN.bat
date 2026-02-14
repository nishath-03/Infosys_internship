@echo off
setlocal enabledelayedexpansion
title FarmXChain Master Launcher

echo ======================================================================
echo   FarmXChain - Integrated Launch System
echo ======================================================================
echo.

:: Check for Java
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Java is not installed. Please install JDK 17+.
    pause
    exit /b
)

:: Check for Node.js
node -v >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not installed. Please install Node.js 18+.
    pause
    exit /b
)

echo [STEP 1] Starting Private Blockchain Node...
echo - RPC: http://127.0.0.1:7545
echo - Explorer: http://localhost:7545/explorer
echo.
start "FarmXChain-Blockchain" cmd /k "call RUN_BLOCKCHAIN.bat"
timeout /t 3 /nobreak >nul

echo [STEP 2] Starting Backend (Spring Boot)...
echo - URL: http://localhost:8085
echo - Port: 8085
echo.
start "FarmXChain-Backend" cmd /k "mvnw.cmd spring-boot:run"

echo Waiting for services to warm up (15 seconds)...
timeout /t 15 /nobreak >nul

echo.
echo [STEP 3] Preparing Frontend...
pushd frontend
if not exist "node_modules\" (
    echo - node_modules not found. Installing dependencies...
    call npm install
)
echo.
echo [STEP 4] Starting Frontend (Vite)...
echo - URL: http://localhost:5173
echo - Port: 5173
echo.
start "FarmXChain-Frontend" cmd /k "npm run dev"
popd

echo.
echo ======================================================================
echo   SUCCESS: SYSTEM LAUNCHED!
echo ======================================================================
echo.
echo   - BACKEND URL:  http://localhost:8085
echo   - FRONTEND URL: http://localhost:5173
echo   - BLOCKCHAIN NODE: Running (http://127.0.0.1:7545)
echo.
echo   You can access the UI at http://localhost:5173
echo   Refer to DEMO_GUIDE.md for login credentials.
echo.
echo   Keep this window open to see the links, or press any key to exit.
echo ======================================================================
pause >nul
exit
