FROM php:8.6.0-cli-bookworm

COPY --from=composer:2.11.3 /usr/bin/composer /usr/local/bin/composer

WORKDIR /workspace