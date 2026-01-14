# Laravel SuperApps - Docker Edition

<p align="center"><a href="https://laravel.com" target="_blank"><img src="https://raw.githubusercontent.com/laravel/art/master/logo-lockup/5%20SVG/2%20CMYK/1%20Full%20Color/laravel-logolockup-cmyk-red.svg" width="400" alt="Laravel Logo"></a></p>

<p align="center">
<a href="https://github.com/laravel/framework/actions"><img src="https://github.com/laravel/framework/workflows/tests/badge.svg" alt="Build Status"></a>
<a href="https://packagist.org/packages/laravel/framework"><img src="https://img.shields.io/packagist/dt/laravel/framework" alt="Total Downloads"></a>
<a href="https://packagist.org/packages/laravel/framework"><img src="https://img.shields.io/packagist/v/laravel/framework" alt="Latest Stable Version"></a>
<a href="https://packagist.org/packages/laravel/framework"><img src="https://img.shields.io/packagist/l/laravel/framework" alt="License"></a>
</p>

## 🐳 Docker Environment Setup

Project ini dikonfigurasi untuk berjalan di Docker dengan stack modern:
- **PHP 8.4** — Runtime untuk Laravel
- **Nginx** — Web Server & Reverse Proxy
- **MySQL 8.0** — Database
- **phpMyAdmin** — Database Management GUI

### Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop) (Windows, Mac, atau Linux)
- Git (untuk clone repository)

### Quick Start

#### 1. Clone & Setup

```bash
git clone  https://github.com/NixRascal/laravel-superapps
cd laravel-superapps
```

#### 2. Build & Start Containers

```powershell
# (Dari folder project)
docker compose up -d --build
```

#### 3. Install Dependencies

```powershell
docker compose exec php bash
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate
exit
```

#### 4. Akses Aplikasi

- **Aplikasi Laravel**: http://localhost:80 atau http://localhost
- **phpMyAdmin**: http://localhost:8080
  - Username: `laravel` / Password: `laravelpassword`
  - Atau root: `root` / Password: `rootpassword`
- **MySQL Connection** (dari host):
  - Host: `127.0.0.1:3306`
  - Database: `laravel`
  - User: `laravel`
  - Password: `laravelpassword`

### File Structure

```
.
├── Dockerfile              # PHP image configuration
├── docker-compose.yml      # Docker services definition
├── php.ini                 # PHP configuration
├── nginx/
│   └── default.conf        # Nginx virtual host config
├── app/                    # Laravel application code
├── config/                 # Laravel configuration
├── database/               # Migrations & seeders
├── resources/              # Views, JS, CSS
├── routes/                 # Route definitions
├── storage/                # Logs, cache, uploads
├── tests/                  # Unit & feature tests
└── vendor/                 # Composer dependencies
```

### Useful Commands

#### Docker Compose

```powershell
# Lihat status container
docker compose ps

# Lihat logs realtime
docker compose logs -f nginx
docker compose logs -f php

# Masuk bash di php container
docker compose exec php bash

# Stop containers
docker compose down

# Rebuild image
docker compose build --no-cache php
```

#### Laravel Artisan (dari dalam container)

```powershell
docker compose exec php bash
php artisan migrate          # Jalankan migrations
php artisan tinker           # Interactive shell
php artisan make:model Post  # Generate model
php artisan queue:work       # Jalankan queue
php artisan serve            # Dev server (optional)
```

#### Database

```powershell
# Akses MySQL CLI
docker compose exec db mysql -u laravel -p laravel

# Akses phpMyAdmin
# Buka http://localhost:8080 di browser
```

### Configuration

#### Environment Variables (`.env`)

File `.env` utama untuk konfigurasi aplikasi:
- `APP_URL` — URL aplikasi (default: `http://localhost:8000`)
- `DB_HOST` — Database host (Docker: `db`)
- `DB_USERNAME` — MySQL user
- `DB_PASSWORD` — MySQL password
- `SESSION_DRIVER` — Session storage (default: `database`)

#### Docker Configuration

Edit `docker-compose.yml` untuk:
- Mengubah port: ubah `"80:80"` menjadi `"3000:80"` untuk port 3000
- Mengubah MySQL password: ubah `MYSQL_PASSWORD` pada service `db`
- Menambah environment variables untuk PHP: tambah di service `php`

Edit `php.ini` untuk:
- Memory limit: ubah `memory_limit = 512M`
- Upload file size: ubah `upload_max_filesize = 50M`
- Execution time: ubah `max_execution_time = 300`

### Troubleshooting

#### 504 Gateway Timeout

**Penyebab**: PHP container tidak tersambung atau error processing request

**Solusi**:
```powershell
# Cek log php
docker compose logs php

# Restart php container
docker compose restart php

# Rebuild image jika perlu
docker compose up -d --build
```

#### Database Connection Refused

**Penyebab**: `.env` masih pakai `DB_HOST=127.0.0.1` (localhost host), bukan `db` (service name)

**Solusi**:
```powershell
# Edit .env
# Ubah DB_HOST=127.0.0.1 menjadi DB_HOST=db

docker compose restart php
docker compose exec php bash
php artisan migrate --force
```

#### Permission Denied (storage, cache)

**Penyebab**: File ownership tidak tepat di container

**Solusi**:
```powershell
docker compose exec php bash
chown -R www-data:www-data storage bootstrap/cache
chmod -R 775 storage bootstrap/cache
exit
```

#### Composer Dependency Error

**Penyebab**: Menjalankan `composer install` di host (bukan di container)

**Solusi**:
```powershell
# Jalankan composer di dalam container
docker compose exec php bash
composer install
exit
```

### Development Tips

1. **Hot Reload**: Edit file `.php`, `.js`, `.css` di host — perubahan langsung terlihat di browser
2. **Database GUI**: Gunakan phpMyAdmin (http://localhost:8080) untuk manage database visual
3. **Debugging**: Set `APP_DEBUG=true` di `.env` untuk error detail di browser
4. **Logs**: Baca logs dengan `docker compose logs -f php` atau di `storage/logs/`

### Production Considerations

Sebelum deploy ke production:
- Ubah password MySQL & root password di `docker-compose.yml`
- Set `APP_DEBUG=false` di `.env`
- Set `APP_ENV=production` di `.env`
- Gunakan `.env.production` atau secrets management untuk production
- Konfigurasi HTTPS/SSL di Nginx
- Setup persistent volume untuk `storage/` folder
- Configure proper logging & monitoring

### About Laravel

Laravel adalah framework web dengan syntax yang ekspresif dan elegan. Dokumentasi lengkap: [Laravel Docs](https://laravel.com/docs)

### License

The Laravel framework is open-sourced software licensed under the [MIT license](https://opensource.org/licenses/MIT).
