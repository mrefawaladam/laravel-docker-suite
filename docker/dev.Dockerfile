FROM dunglas/frankenphp:1-php8.3

# Install deps Laravel
RUN apt-get update && apt-get install -y git unzip libpq-dev libpng-dev libjpeg-dev libfreetype6-dev libicu-dev libzip-dev \
    libxml2-dev libxslt1-dev libonig-dev libcurl4-openssl-dev \
    && docker-php-ext-install pdo pdo_mysql gd pcntl intl zip xml xsl mbstring curl

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /app

# Copy source code first
COPY ./src /app

# Install dependencies
RUN composer install --no-interaction --prefer-dist

# Setup Laravel
RUN cp .env.example .env || true
RUN php artisan key:generate --no-interaction || true

# Set permissions
RUN chown -R www-data:www-data /app/storage /app/bootstrap/cache

# Expose port
EXPOSE 8000

# FrankenPHP with Octane for development
CMD ["php", "artisan", "octane:start", "--server=frankenphp", "--host=0.0.0.0", "--port=8000", "--watch"]