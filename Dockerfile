FROM php:8.3-apache

# Enable Apache modules (mirrors your a2enmod calls)
RUN a2enmod rewrite ssl remoteip

# Install extensions that need apt packages first, then use the
# built-in docker-php-ext-install helper for the rest
RUN apt-get update && apt-get install -y --no-install-recommends \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    libyaml-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install mysqli pdo pdo_mysql gd \
    && pecl install yaml \
    && docker-php-ext-enable yaml \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

EXPOSE 80 443
