# FrankenPHP Docker Images

FrankenPHP on Alpine with PHP 8.5 and Composer. Xdebug is included in `dev` only.

## Build

```bash
docker build --target dev -t frankenphp:php8.5-dev .
docker build -t frankenphp:php8.5 .
```

Set a different PHP version with `--build-arg PHP_VERSION=<version>`.

## Publish

Push a PHP version tag to publish both images to GHCR for `linux/amd64` and `linux/arm64`. [Workflow](.github/workflows/build-images.yml)

```bash
git tag php8.5
git push origin php8.5
```

## Pull

Use your lowercase GitHub repository path. For private packages, run `docker login ghcr.io` first.

```bash
docker pull ghcr.io/liam-pat/frankenphp:php8.5-dev
docker pull ghcr.io/liam-pat/frankenphp:php8.5
```