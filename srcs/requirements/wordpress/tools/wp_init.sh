#!/bin/bash
set -e
cd /var/www/html
until mysqladmin ping -h mariadb -u"${MDB_USER}" -p"${MDB_PASSWORD}" --silent; do
    sleep 2
done
if [ ! -f wp-load.php ]; then
    wp core download --allow-root
fi
if [ ! -f wp-config.php ]; then
    wp config create --allow-root \
        --dbname="${MDB_DATABASE}" \
        --dbuser="${MDB_USER}" \
        --dbpass="${MDB_PASSWORD}" \
        --dbhost=mariadb
    wp core install --allow-root \
        --url="https://${DOMAIN_NAME}" \
        --title="My Inception website" \
        --admin_user="${WP_ADMIN_USER}" \
        --admin_password="${WP_ADMIN_PASSWORD}" \
        --admin_email="${WP_ADMIN_EMAIL}"
    wp user create --allow-root \
        "${WP_USER}" "${WP_USER_EMAIL}" \
        --role=author \
        --user_pass="${WP_USER_PASSWORD}"
fi
chown -R www-data:www-data /var/www/html
exec php-fpm8.2 -F
