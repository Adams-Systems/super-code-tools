FROM php:8.4-cli-alpine

# Install Node tools and php extensions
RUN apk update && apk add build-base icu-dev libxml2-dev nodejs npm composer \
    php-intl php-xml php-xmlwriter php-dom php-simplexml php-tokenizer php-opcache

# Configure PHP opcache
COPY ./php/opcache.ini /usr/local/etc/php/conf.d/opcache.ini

ENV PHP_MEMORY_LIMIT=-1

COPY bin /usr/local/bin
COPY tools /app/tools
RUN composer -d /app/tools install --no-scripts --no-plugins

# Install NPM packages
RUN cd /app/tools && npm ci

RUN ln -s /app/tools /app/code-tools

WORKDIR /app/tools
