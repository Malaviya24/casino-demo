@echo off
echo Starting TubaraoBet Casino Services...
echo.

REM Check if PHP is installed
php --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: PHP is not installed or not in PATH
    pause
    exit /b 1
)

echo Starting WebSocket Server (Terminal 1)...
start "WebSocket Server" cmd /k "cd PTWebSocket && node ServerMN.js"

timeout /t 3 /nobreak >nul

echo Starting Arcade Server (Terminal 2)...
start "Arcade Server" cmd /k "cd PTWebSocket && node Arcade.js"

timeout /t 3 /nobreak >nul

echo Starting Laravel Development Server (Terminal 3)...
start "Laravel Server" cmd /k "php artisan serve --host=0.0.0.0 --port=8000"

timeout /t 3 /nobreak >nul

echo Starting Queue Worker (Terminal 4)...
start "Queue Worker" cmd /k "php artisan queue:work"

echo.
echo All services started!
echo.
echo Access points:
echo - Frontend: http://localhost:8000
echo - Backend: http://localhost:8000/backend
echo - WebSocket: ws://localhost:12053/slots
echo - Arcade: ws://localhost:12087/arcade
echo.
echo Press any key to exit...
pause >nul
