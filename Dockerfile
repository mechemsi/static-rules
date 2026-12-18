FROM php:8.6-cli@sha256:060926276f19a3b1044404d9494dc55203f73609e9a76e871f0866cb10d399ed

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    zip \
    unzip \
    curl \
    libonig-dev \
    && rm -rf /var/lib/apt/lists/*

# PHP 8.6's CLI image no longer bundles mbstring.
RUN docker-php-ext-install \
    mbstring \
    pcntl

# Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

RUN usermod -u 1000 www-data && groupmod -g 1000 www-data
# Set working directory
WORKDIR /var/www/html

# Install dependencies when container starts
RUN composer --version
