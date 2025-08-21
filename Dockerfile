FROM php:8.2-fpm

# Installer les dépendances et l'extension MongoDB
RUN apt-get update && apt-get install -y \
    git curl zip unzip libzip-dev libpng-dev libonig-dev libxml2-dev \
    libjpeg-dev libfreetype6-dev \
    && pecl install mongodb \
    && docker-php-ext-enable mongodb

# Installer Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www

COPY . .

# Installer le package MongoDB pour Laravel si pas encore installé
RUN composer require jenssegers/mongodb

# Installer toutes les dépendances composer
RUN composer install --no-interaction --prefer-dist --optimize-autoloader

# Nettoyer le cache Laravel
RUN php artisan config:clear && php artisan route:clear && php artisan view:clear

# Permissions pour le stockage
RUN chown -R www-data:www-data /var/www && chmod -R 755 /var/www/storage

EXPOSE 8000

CMD php artisan serve --host=0.0.0.0 --port=8000
