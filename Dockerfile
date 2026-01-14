FROM php:8.4-fpm

# Install system dependencies and PHP extensions commonly used by Laravel
RUN apt-get update && apt-get install -y \
    libpng-dev libonig-dev libxml2-dev zip unzip git curl \
  && docker-php-ext-install pdo_mysql mbstring exif pcntl bcmath gd xml \
  && rm -rf /var/lib/apt/lists/*

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

# Set recommended permissions for Laravel
RUN chown -R www-data:www-data /var/www/html \
  && chmod -R 755 /var/www/html

# Copy custom php.ini (optional)
COPY php.ini /usr/local/etc/php/php.ini

EXPOSE 9000
CMD ["php-fpm"]
