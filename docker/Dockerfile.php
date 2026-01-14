# PHP 7.4 FPM with ionCube Loader for GNUBOARD 5
FROM php:7.4-fpm

LABEL maintainer="IGC Cert <admin@igcert.org>"
LABEL description="PHP 7.4 FPM with ionCube Loader for GNUBOARD 5"

# Install system dependencies
RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    libzip-dev \
    libxml2-dev \
    libcurl4-openssl-dev \
    libonig-dev \
    libssl-dev \
    unzip \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Configure and install PHP extensions
RUN docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) \
    mysqli \
    pdo_mysql \
    gd \
    mbstring \
    zip \
    xml \
    curl \
    opcache \
    exif

# Install ionCube Loader
RUN cd /tmp \
    && curl -fsSL https://downloads.ioncube.com/loader_downloads/ioncube_loaders_lin_x86-64.tar.gz -o ioncube.tar.gz \
    && tar xzf ioncube.tar.gz \
    && mv ioncube/ioncube_loader_lin_7.4.so $(php-config --extension-dir)/ \
    && echo "zend_extension=ioncube_loader_lin_7.4.so" > /usr/local/etc/php/conf.d/00-ioncube.ini \
    && rm -rf /tmp/ioncube*

# Copy PHP configuration
COPY php.ini /usr/local/etc/php/conf.d/custom.ini

# Create necessary directories
RUN mkdir -p /var/log/php /var/lib/php/sessions \
    && chown -R www-data:www-data /var/log/php /var/lib/php/sessions

# Set working directory
WORKDIR /var/www/html

# Set user
RUN usermod -u 1000 www-data && groupmod -g 1000 www-data

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD php-fpm -t || exit 1

EXPOSE 9000

CMD ["php-fpm"]
