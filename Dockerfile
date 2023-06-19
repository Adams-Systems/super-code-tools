FROM 501698892924.dkr.ecr.eu-west-1.amazonaws.com/ps-docker-images/ps-php-fpm:8.2

# Install Node tools
RUN apk update && apk add nodejs npm

ENV PHP_MEMORY_LIMIT=-1

COPY bin /usr/local/bin
COPY code-tools /app/tools
RUN composer -d /app/tools install --no-scripts --no-plugins

# Install NPM packages
RUN cd /app/tools && pnpm ci

WORKDIR /app/tools
