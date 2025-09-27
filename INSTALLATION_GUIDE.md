# TubaraoBet Casino - Local Installation Guide

## Prerequisites

### Required Software:
1. **PHP 7.3+** with extensions: PDO, MySQL, GD, OpenSSL, Mbstring, Tokenizer, XML, Ctype, JSON, BCMath
2. **MySQL 5.6+** or **MariaDB 10.2+**
3. **Node.js 12+** (Already installed ✓)
4. **Composer** (PHP dependency manager)
5. **Web Server** (Apache/Nginx) or use PHP built-in server

## Installation Steps

### Step 1: Install PHP and Composer

#### Option A: XAMPP (Recommended for Windows)
1. Download XAMPP from https://www.apachefriends.org/download.html
2. Install XAMPP with PHP 7.4 or 8.0
3. Add `C:\xampp\php` to your Windows PATH environment variable
4. Restart your command prompt

#### Option B: Manual PHP Installation
1. Download PHP from https://windows.php.net/download/
2. Extract to `C:\php`
3. Add `C:\php` to your Windows PATH
4. Copy `php.ini-development` to `php.ini`
5. Enable required extensions in `php.ini`:
   ```
   extension=pdo_mysql
   extension=gd
   extension=openssl
   extension=mbstring
   extension=tokenizer
   extension=xml
   extension=ctype
   extension=json
   extension=bcmath
   ```

### Step 2: Install Composer
1. Download Composer from https://getcomposer.org/download/
2. Run the installer or download `composer.phar`
3. Add Composer to your PATH

### Step 3: Install MySQL
1. Download MySQL from https://dev.mysql.com/downloads/mysql/
2. Install MySQL Server
3. Remember your root password

### Step 4: Run Installation Scripts

#### Quick Installation (Windows):
```bash
# 1. Install dependencies
install.bat

# 2. Setup database
setup_database.bat

# 3. Start all services
start_services.bat
```

#### Manual Installation:
```bash
# 1. Install PHP dependencies
composer install --no-dev --optimize-autoloader

# 2. Install Node.js dependencies
cd PTWebSocket
npm install
cd ..

# 3. Setup environment
copy .env.example .env
# Edit .env with your database credentials

# 4. Generate application key
php artisan key:generate

# 5. Setup database
mysql -u root -p
CREATE DATABASE betprophecydb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
exit

# Import database files
mysql -u root -p betprophecydb < INSTALL/database.sql
mysql -u root -p betprophecydb < "INSTALL/Agregada Dump data w_fish_bank.sql"
mysql -u root -p betprophecydb < "INSTALL/Agregada Dump data w_games.sql"
mysql -u root -p betprophecydb < "INSTALL/Agregada Dump data w_shop_categories.sql"
mysql -u root -p betprophecydb < "INSTALL/Agregada Dump data w_shops_user.sql"
mysql -u root -p betprophecydb < "INSTALL/Agregada Dump data w_shops.sql"
mysql -u root -p betprophecydb < "INSTALL/Agregada Dump data w_users.sql"
```

### Step 5: Configure Environment

Edit `.env` file with your database credentials:
```env
APP_NAME=GOLDSVET
APP_ENV=local
APP_KEY=base64:IMaYYC/RayfZKhyrzuJQ1NVV+cKNKRnmG5PIjEFiX1E=
APP_DEBUG=true
APP_URL=http://localhost:8000

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=betprophecydb
DB_USERNAME=root
DB_PASSWORD=your_mysql_password
```

### Step 6: Start Services

#### Option A: Use the batch script
```bash
start_services.bat
```

#### Option B: Manual start (4 terminals needed)

**Terminal 1 - WebSocket Server:**
```bash
cd PTWebSocket
node ServerMN.js
```

**Terminal 2 - Arcade Server:**
```bash
cd PTWebSocket
node Arcade.js
```

**Terminal 3 - Laravel Server:**
```bash
php artisan serve --host=0.0.0.0 --port=8000
```

**Terminal 4 - Queue Worker:**
```bash
php artisan queue:work
```

## Access Points

- **Frontend**: http://localhost:8000
- **Backend Admin**: http://localhost:8000/backend
- **WebSocket**: ws://localhost:12053/slots
- **Arcade**: ws://localhost:12087/arcade

## Default Credentials

- **Admin Username**: admin
- **Admin Password**: 123456

## Troubleshooting

### Common Issues:

1. **PHP not found**: Add PHP to your Windows PATH
2. **Composer not found**: Install Composer and add to PATH
3. **MySQL connection failed**: Check database credentials in .env
4. **WebSocket not working**: Check if ports 12053 and 12087 are available
5. **Permission errors**: Run as administrator or check file permissions

### Port Requirements:
- 8000: Laravel development server
- 12053: WebSocket server
- 12087: Arcade server
- 3306: MySQL (default)

## Project Structure

- `app/`: Laravel application code
- `app/Games/`: 5000+ slot game files
- `PTWebSocket/`: Real-time game server (Node.js)
- `public/`: Web-accessible files
- `resources/views/`: Blade templates
- `INSTALL/`: Database files and setup scripts
- `config/`: Laravel configuration files

## Features

- Multi-role user system (Admin, Agent, Distributor, Manager, Cashier, User)
- 5000+ slot games from various providers
- Real-time WebSocket gaming
- Multi-tenant shop system
- Payment processing (Cryptocurrency + Traditional)
- Tournament system
- Bonus and reward system
- Comprehensive statistics and reporting
- Mobile-responsive design

## Support

If you encounter issues:
1. Check the Laravel logs in `storage/logs/`
2. Verify all services are running
3. Check database connection
4. Ensure all required PHP extensions are enabled
