FROM wordpress:apache

RUN a2enmod headers rewrite

COPY ./wordpress/custom-config/apache.conf /etc/apache2/conf-available/custom.conf
COPY ./wordpress/custom-config/php.ini /usr/local/etc/php/conf.d/custom.ini

RUN a2enconf custom

# Очистка
RUN rm -rf /var/lib/apt/lists/*