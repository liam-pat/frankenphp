# FrankenPHP Docker Images

FrankenPHP on Alpine with Composer. Only the `dev` image includes Xdebug.

## Build

```bash
PHP_VERSION=8.6
docker build --build-arg "PHP_VERSION=$PHP_VERSION" --target dev -t "frankenphp:php${PHP_VERSION}-dev" .
docker build --build-arg "PHP_VERSION=$PHP_VERSION" -t "frankenphp:php${PHP_VERSION}" .
```

## Publish

Pushing `php8.6` passes `PHP_VERSION=8.6` to both builds and publishes them to GHCR for `linux/amd64` and `linux/arm64`. [Workflow](.github/workflows/build-images.yml)

```bash
git tag php8.6
git push origin php8.6
```

## Pull

After publishing, pull the matching tags. For private packages, run `docker login ghcr.io` first.

```bash
docker pull ghcr.io/liam-pat/frankenphp:php8.6-dev
docker pull ghcr.io/liam-pat/frankenphp:php8.6
```