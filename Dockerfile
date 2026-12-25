ARG PHP_VERSION=8.6

FROM dunglas/frankenphp:1-php${PHP_VERSION}-alpine AS base

# Bootstrap PECL from PHP's bundled installer when missing (pear.php.net can return an empty file).
RUN <<'SH'
set -eu
if ! command -v pecl >/dev/null; then
    tar -Jxf /usr/src/php.tar.xz -C /tmp --strip-components=2 --wildcards '*/pear/install-pear-nozlib.phar'
    php -n -d memory_limit=-1 /tmp/install-pear-nozlib.phar -d /usr/local/lib/php -b /usr/local/bin
    rm -rf /tmp/install-pear-nozlib.phar /tmp/pear
fi
SH

RUN install-php-extensions \
    bcmath calendar exif ftp gd intl mbstring mongodb opcache \
    pcntl pdo_mysql pdo_pgsql pgsql redis-6.4.0RC3 sockets zip

RUN apk add --no-cache bash curl git openssh-client unzip

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer

FROM base AS dev
RUN install-php-extensions xdebug/xdebug@3.6.0alpha1

FROM base AS prod
