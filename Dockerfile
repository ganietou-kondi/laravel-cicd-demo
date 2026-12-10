# Généré par cicd-setup (stack PHP / Laravel). Modifiable : ce fichier n'est jamais réécrit.
FROM php:8.4-cli
RUN apt-get update \
 && apt-get install -y --no-install-recommends git unzip libzip-dev libpng-dev libonig-dev libxml2-dev \
 && docker-php-ext-install pdo_mysql zip bcmath \
 && rm -rf /var/lib/apt/lists/*
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
WORKDIR /app
COPY . .
RUN composer install --no-dev --no-interaction --prefer-dist --no-scripts \
 && composer dump-autoload --optimize --no-dev
ENV PORT=8000 APP_ENV=production APP_DEBUG=false
EXPOSE 8000
CMD ["sh", "-c", "php artisan serve --host=0.0.0.0 --port=${PORT}"]
