FROM wordpress:apache

WORKDIR /usr/src/wordpress

RUN apt-get update; \
    apt-get install -y --no-install-recommends;
RUN a2enmod headers
RUN a2enmod proxy
RUN a2enmod proxy_http
RUN a2enmod ssl
#ADD --chown=www-data:www-data elb-status.html .
#ADD ./plugins/* /var/www/html/wp-content/plugins/
#COPY ./themes/* /var/www/html/wp-content/themes/
