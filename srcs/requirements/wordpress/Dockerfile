FROM debian:bookworm

RUN apt-get update && apt-get install -y \
    curl mariadb-client php-fpm php-mysql php-curl php-gd php-intl \
    php-mbstring php-xml php-zip && rm -rf /var/lib/apt/lists/*

RUN curl -o /usr/local/bin/wp https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x /usr/local/bin/wp

COPY config/www.conf /etc/php/8.2/fpm/pool.d/www.conf
COPY tools/wp_init.sh /usr/local/bin/wp_init.sh
RUN chmod +x /usr/local/bin/wp_init.sh && mkdir -p /run/php /var/www/html

WORKDIR /var/www/html

EXPOSE 9000

ENTRYPOINT ["wp_init.sh"]
