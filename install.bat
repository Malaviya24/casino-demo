@echo off
echo Installing TubaraoBet Casino Website...
echo.

REM Check if PHP is installed
php --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: PHP is not installed or not in PATH
    echo Please install PHP 7.3+ and add it to your PATH
    echo Download from: https://windows.php.net/download/
    pause
    exit /b 1
)

REM Check if Composer is available
composer --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Using local composer.phar...
    set COMPOSER_CMD=php composer.phar
) else (
    set COMPOSER_CMD=composer
)

echo Step 1: Installing PHP dependencies...
%COMPOSER_CMD% install --no-dev --optimize-autoloader
if %errorlevel% neq 0 (
    echo ERROR: Failed to install PHP dependencies
    pause
    exit /b 1
)

echo Step 2: Installing Node.js dependencies for WebSocket...
cd PTWebSocket
npm install
if %errorlevel% neq 0 (
    echo ERROR: Failed to install Node.js dependencies
    pause
    exit /b 1
)
cd ..

echo Step 3: Setting up environment file...
if not exist .env (
    copy .env.example .env
    echo Created .env file from .env.example
    echo Please edit .env file with your database credentials
)

echo Step 4: Generating application key...
%COMPOSER_CMD% run-script post-root-package-install
php artisan key:generate

echo Step 5: Setting permissions...
if exist storage (
    echo Setting storage permissions...
)

echo.
echo Installation completed!
echo.
echo Next steps:
echo 1. Edit .env file with your database credentials
echo 2. Import database files from INSTALL/ directory
echo 3. Run: start_services.bat
echo.
pause
