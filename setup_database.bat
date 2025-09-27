@echo off
echo Setting up TubaraoBet Database...
echo.

REM Check if MySQL is available
mysql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: MySQL is not installed or not in PATH
    echo Please install MySQL and add it to your PATH
    pause
    exit /b 1
)

echo Please enter your MySQL root password:
set /p MYSQL_PASSWORD=

echo Creating database...
mysql -u root -p%MYSQL_PASSWORD% -e "CREATE DATABASE IF NOT EXISTS betprophecydb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"

echo Importing main database structure...
mysql -u root -p%MYSQL_PASSWORD% betprophecydb < INSTALL\database.sql

echo Importing additional data...
if exist "INSTALL\Agregada Dump data w_fish_bank.sql" (
    mysql -u root -p%MYSQL_PASSWORD% betprophecydb < "INSTALL\Agregada Dump data w_fish_bank.sql"
)

if exist "INSTALL\Agregada Dump data w_games.sql" (
    mysql -u root -p%MYSQL_PASSWORD% betprophecydb < "INSTALL\Agregada Dump data w_games.sql"
)

if exist "INSTALL\Agregada Dump data w_shop_categories.sql" (
    mysql -u root -p%MYSQL_PASSWORD% betprophecydb < "INSTALL\Agregada Dump data w_shop_categories.sql"
)

if exist "INSTALL\Agregada Dump data w_shops_user.sql" (
    mysql -u root -p%MYSQL_PASSWORD% betprophecydb < "INSTALL\Agregada Dump data w_shops_user.sql"
)

if exist "INSTALL\Agregada Dump data w_shops.sql" (
    mysql -u root -p%MYSQL_PASSWORD% betprophecydb < "INSTALL\Agregada Dump data w_shops.sql"
)

if exist "INSTALL\Agregada Dump data w_users.sql" (
    mysql -u root -p%MYSQL_PASSWORD% betprophecydb < "INSTALL\Agregada Dump data w_users.sql"
)

echo Database setup completed!
echo.
echo Default admin credentials:
echo Username: admin
echo Password: 123456
echo.
pause
