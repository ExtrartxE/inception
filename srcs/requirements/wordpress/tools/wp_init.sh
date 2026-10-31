#!/bin/bash
set -e
cd /var/www/html
DB_PASS="$(cat /run/secrets/db_password)"
WP_ADMIN_PASS="$(cat /run/secrets/wp_admin_password)"
WP_USER_PASS="$(cat /run/secrets/wp_user_password)"
until mysqladmin ping -h mariadb -u"${MDB_USER}" -p"${DB_PASS}" --silent; do
    sleep 2
done
if [ ! -f wp-load.php ]; then
    wp core download --allow-root
fi
if [ ! -f wp-config.php ]; then
    wp config create --allow-root \
        --dbname="${MDB_DATABASE}" \
        --dbuser="${MDB_USER}" \
        --dbpass="${DB_PASS}" \
        --dbhost=mariadb
    wp core install --allow-root \
        --url="https://${DOMAIN_NAME}" \
        --title="My Inception website" \
        --admin_user="${WP_ADMIN_USER}" \
        --admin_password="${WP_ADMIN_PASS}" \
        --admin_email="${WP_ADMIN_EMAIL}"
    wp user create --allow-root \
        "${WP_USER}" "${WP_USER_EMAIL}" \
        --role=author \
        --user_pass="${WP_USER_PASS}"
fi
chown -R www-data:www-data /var/www/html
exec php-fpm8.2 -F
