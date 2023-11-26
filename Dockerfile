FROM php:8.2-fpm-alpine

# Install Node tools and php extensions
RUN apk update && apk add build-base icu-dev libxml2-dev nodejs npm composer \
    php-intl php-xml php-xmlwriter php-dom php-simplexml php-tokenizer

ENV PHP_MEMORY_LIMIT=-1

COPY bin /usr/local/bin
COPY tools /app/tools
RUN composer -d /app/tools install --no-scripts --no-plugins

# Install NPM packages
RUN cd /app/tools && npm ci

WORKDIR /app/tools
