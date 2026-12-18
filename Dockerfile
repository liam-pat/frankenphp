ARG PHP_VERSION=8.6

FROM dunglas/frankenphp:1-php${PHP_VERSION}-alpine AS base

# PHP 8.6 omits PECL. Bootstrap it from PHP's bundled installer.
RUN if ! command -v pecl >/dev/null; then \
        docker-php-source extract \
        && php -n -d memory_limit=-1 /usr/src/php/pear/install-pear-nozlib.phar \
            -d /usr/local/lib/php -b /usr/local/bin \
        && docker-php-source delete \
        && pecl version; \
    fi

RUN apk add --no-cache bash openssh-client curl unzip wget git \
    && install-php-extensions \
        bcmath \
        calendar \
        ftp \
        gd \
        mbstring \
        exif \
        mongodb \
        opcache \
        pcntl \
        pdo_mysql \
        pdo_pgsql \
        pgsql \
        redis-6.4.0RC2 \
        sockets \
        zip

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer

FROM base AS dev
RUN install-php-extensions xdebug/xdebug@3.6.0alpha1

FROM base AS prod
