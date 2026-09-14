FROM dunglas/frankenphp:php8.5-alpine

LABEL org.opencontainers.image.authors="jn.germon@code202.fr"

RUN apk add --no-cache \
    bash \
    curl \
    && install-php-extensions \
    redis \
    bcmath \
    intl \
    opcache \
    pdo \
    pdo_pgsql \
    zip \
    gd

RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer


ENV COMPOSER_MEMORY_LIMIT=-1

COPY php.ini /usr/local/etc/php/conf.d/app.ini

RUN chmod 644 /usr/local/etc/php/conf.d/app.ini \
    && chown -R www-data:www-data /data/caddy /config/caddy /app

ENV SERVER_NAME=:80
ENV SERVER_ROOT=/srv/app/public
