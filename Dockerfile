FROM php:8.3-apache

# lsb-release and procps power the optional "showSysInfo" panel
RUN apt-get update \
    && apt-get install -y --no-install-recommends lsb-release procps \
    && rm -rf /var/lib/apt/lists/*

RUN a2enmod rewrite

# Vitality GOES relies on .htaccess for routing
RUN sed -ri 's!AllowOverride None!AllowOverride All!g' /etc/apache2/apache2.conf

COPY html/ /var/www/html/
RUN chown -R www-data:www-data /var/www/html
