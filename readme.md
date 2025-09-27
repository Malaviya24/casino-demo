# 🎰 TUBARÃOBET Casino Platform

A comprehensive online casino platform built with Laravel 8.x, featuring multiple themes, real-time gaming, and complete admin management system.

## 🌟 Features

### 🎮 Gaming Features
- **Multiple Game Categories**: Slots, Jackpot, Roulette, Live Casino
- **Real-time Gaming**: WebSocket integration for live games
- **Tournament System**: Automated tournaments with prizes
- **Progressive Jackpots**: Real-time jackpot tracking
- **Demo Mode**: Free play for testing games

### 🎨 Frontend Themes
- **Tropicoblack Theme**: Dark, modern casino interface
- **Default Theme**: Clean, professional design
- **Woocasino Theme**: Alternative casino styling
- **Responsive Design**: Mobile-optimized interface

### 👤 User Management
- **User Registration/Login**: Secure authentication
- **Profile Management**: Complete user profiles
- **Role-based Access**: Admin, User, Agent roles
- **Two-Factor Authentication**: Enhanced security
- **Session Management**: Secure session handling

### 💰 Payment System
- **Multiple Payment Methods**: Coinbase, BTCPayServer
- **Balance Management**: Real-time balance updates
- **Transaction History**: Complete transaction logs
- **Refund System**: Automated refund processing

### 🏆 Admin Panel
- **Dashboard**: Comprehensive analytics
- **Game Management**: Add/edit/remove games
- **User Management**: User administration
- **Shop Management**: Multi-shop support
- **Tournament Management**: Create and manage tournaments
- **Payment Settings**: Configure payment methods

## 🚀 Installation

### Prerequisites
- PHP 7.3+ or PHP 8.0+
- MySQL 5.7+
- Node.js 14+
- Composer
- XAMPP (recommended for Windows)

### Quick Start

1. **Clone the repository**
   ```bash
   git clone https://github.com/Malaviya24/casino-demo.git
   cd casino-demo
   ```

2. **Install PHP dependencies**
   ```bash
   composer install
   ```

3. **Install Node.js dependencies**
   ```bash
   cd PTWebSocket
   npm install
   cd ..
   ```

4. **Environment setup**
   ```bash
   cp .env.example .env
   php artisan key:generate
   ```

5. **Database setup**
   ```bash
   # Create database
   mysql -u root -p
   CREATE DATABASE betprophecydb;
   
   # Import database
   mysql -u root -p betprophecydb < INSTALL/database.sql
   ```

6. **Configure environment**
   Update `.env` file with your database credentials:
   ```env
   DB_CONNECTION=mysql
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_DATABASE=betprophecydb
   DB_USERNAME=root
   DB_PASSWORD=
   ```

7. **Run migrations**
   ```bash
   php artisan migrate
   ```

8. **Start services**
   ```bash
   # Start Laravel server
   php artisan serve
   
   # Start WebSocket server (in new terminal)
   cd PTWebSocket
   node ServerMN.js
   
   # Start Arcade server (in new terminal)
   cd PTWebSocket
   node Arcade.js
   ```

## 🌐 Access Points

- **Frontend**: `http://localhost:8000`
- **Admin Panel**: `http://localhost:8000/back`
- **Default Admin**: 
  - Username: `admin@admin.com`
  - Password: `123456`

## 🎯 Default Configuration

### Admin User
- **Email**: admin@admin.com
- **Password**: 123456
- **Role**: Administrator

### Shop Configuration
- **Shop ID**: 1
- **Frontend Theme**: Tropicoblack
- **Currency**: PLN/EUR

### Sample Games
- Book of Ra
- Starburst
- Gonzo's Quest

## 🛠️ Technology Stack

### Backend
- **Laravel 8.x**: PHP framework
- **MySQL**: Database
- **Redis**: Caching and sessions
- **WebSockets**: Real-time communication

### Frontend
- **Blade Templates**: Server-side rendering
- **AngularJS**: Client-side framework
- **jQuery**: JavaScript library
- **Bootstrap**: CSS framework
- **SCSS**: CSS preprocessing

### Real-time Features
- **Node.js**: WebSocket server
- **Socket.io**: Real-time communication
- **Arcade Server**: Game management

## 📁 Project Structure

```
casino-demo/
├── app/                    # Laravel application
│   ├── Http/Controllers/   # Controllers
│   ├── Models/            # Eloquent models
│   ├── Events/            # Event handlers
│   └── Services/          # Business logic
├── resources/views/        # Blade templates
│   └── frontend/          # Frontend themes
│       ├── Tropicoblack/  # Dark theme
│       ├── Default/       # Default theme
│       └── Woocasino/     # Alternative theme
├── public/                # Public assets
│   ├── frontend/          # Frontend assets
│   └── back/              # Admin assets
├── PTWebSocket/           # Node.js WebSocket server
├── database/              # Migrations and seeds
├── routes/                # Route definitions
└── config/                # Configuration files
```

## 🎮 Game Integration

### Supported Game Providers
- **Pragmatic Play**
- **NetEnt**
- **Microgaming**
- **Evolution Gaming**
- **Greentube**

### Adding New Games
1. Add game to database
2. Configure game settings
3. Set up game categories
4. Test game functionality

## 🔧 Configuration

### Theme Switching
```php
// Change shop frontend theme
DB::table('settings')->where('key', 'frontend')->update(['value' => 'Tropicoblack']);
```

### Payment Configuration
Update payment settings in admin panel:
- Coinbase API configuration
- BTCPayServer settings
- Payment method activation

## 🚀 Deployment

### Production Setup
1. **Server Requirements**
   - PHP 7.3+ with extensions
   - MySQL 5.7+
   - Node.js 14+
   - Redis server
   - SSL certificate

2. **Environment Configuration**
   ```env
   APP_ENV=production
   APP_DEBUG=false
   DB_CONNECTION=mysql
   REDIS_HOST=127.0.0.1
   ```

3. **Optimization**
   ```bash
   php artisan config:cache
   php artisan route:cache
   php artisan view:cache
   ```

## 📊 Monitoring

### Logs
- **Application Logs**: `storage/logs/laravel.log`
- **WebSocket Logs**: Console output
- **Error Tracking**: Laravel error handling

### Performance
- **Database Queries**: Query optimization
- **Caching**: Redis caching
- **Asset Optimization**: Minified CSS/JS

## 🤝 Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

For support and questions:
- **Email**: support@tubaraobet.com
- **Telegram**: [@TubaraoBetSupport](https://t.me/+WlP9ZzEPmbY1OTc5)
- **Documentation**: [Wiki](https://github.com/Malaviya24/casino-demo/wiki)

## 🎯 Roadmap

- [ ] Mobile app integration
- [ ] Additional payment methods
- [ ] Live dealer games
- [ ] Sports betting module
- [ ] Multi-language support
- [ ] Advanced analytics

## 🙏 Acknowledgments

- Laravel framework
- Bootstrap for UI components
- AngularJS for frontend functionality
- All game providers for their APIs

## 🌐 Repository Information

- **GitHub Repository**: https://github.com/Malaviya24/casino-demo
- **Issues & Support**: https://github.com/Malaviya24/casino-demo/issues
- **Discussions**: https://github.com/Malaviya24/casino-demo/discussions

## 📁 Project Structure

```
casino-demo/
├── app/                    # Laravel application logic
├── config/                 # Configuration files
├── database/               # Migrations and seeds
├── public/                 # Web-accessible files
│   ├── frontend/           # Frontend themes
│   │   ├── Tropicoblack/   # Dark casino theme (Active)
│   │   ├── Default/        # Default theme
│   │   └── Woocasino/      # Alternative theme
│   └── games/              # Game assets
├── PTWebSocket/            # Real-time gaming server
├── resources/views/        # Blade templates
├── routes/                 # Application routes
└── storage/                # File storage
```

---

**Made with ❤️ for the gaming community**