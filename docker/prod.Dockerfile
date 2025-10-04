FROM dunglas/frankenphp:1-php8.3 AS build

WORKDIR /app

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Copy composer files first for better caching
COPY ./src/composer.json ./src/composer.lock ./

# Install dependencies optimized for production
RUN composer install --optimize-autoloader --no-dev --no-progress --no-interaction

# Copy source code
COPY ./src /app

# Setup Laravel
RUN cp .env.example .env || true
RUN php artisan key:generate --no-interaction || true

# Laravel optimize for production
RUN php artisan config:cache && php artisan route:cache && php artisan view:cache

FROM dunglas/frankenphp:1-php8.3

WORKDIR /app

# Copy from build stage
COPY --from=build /app /app

# Set permissions
RUN chown -R www-data:www-data /app/storage /app/bootstrap/cache

# Expose port
EXPOSE 8000

# FrankenPHP with Octane for production
CMD ["php", "artisan", "octane:start", "--server=frankenphp", "--host=0.0.0.0", "--port=8000"]