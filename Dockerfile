ARG PHP_VERSION=8.6

FROM dunglas/frankenphp:1-php${PHP_VERSION}-alpine AS base

RUN apk add --no-cache bash openssh-client curl unzip wget git \
    && install-php-extensions \
        bcmath \
        calendar \
        ftp \
        gd \
        igbinary \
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
