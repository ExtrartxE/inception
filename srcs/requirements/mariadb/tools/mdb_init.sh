#!/bin/bash
set -e
DB_PASS="$(cat /run/secrets/db_password)"
ROOT_PASS="$(cat /run/secrets/db_root_password)"
mkdir -p /run/mysqld
chown -R mysql:mysql /run/mysqld
if [ ! -f /var/lib/mysql/.inception_done ]; then
    [ -d /var/lib/mysql/mysql ] || mariadb-install-db --user=mysql --datadir=/var/lib/mysql > /dev/null
    mariadbd --user=mysql --skip-networking &
    pid="$!"
    until mariadb-admin ping --silent > /dev/null 2>&1; do
        sleep 1
    done
    mariadb -u root << SQL
CREATE DATABASE IF NOT EXISTS \`${MDB_DATABASE}\`;
CREATE USER IF NOT EXISTS '${MDB_USER}'@'%' IDENTIFIED BY '${DB_PASS}';
GRANT ALL PRIVILEGES ON \`${MDB_DATABASE}\`.* TO '${MDB_USER}'@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${ROOT_PASS}';
FLUSH PRIVILEGES;
SQL
    mariadb-admin -u root -p"${ROOT_PASS}" shutdown
    wait "$pid"
    touch /var/lib/mysql/.inception_done
fi
exec mariadbd --user=mysql --bind-address=0.0.0.0 --port=3306
