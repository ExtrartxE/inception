#!/bin/bash
set -e

mkdir -p /run/mysqld
chown -R mysql:mysql /run/mysqld

# Première initialisation seulement (base vide)
if [ ! -f /var/lib/mysql/.inception_done ]; then
    [ -d /var/lib/mysql/mysql ] || mariadb-install-db --user=mysql --datadir=/var/lib/mysql > /dev/null

    # Serveur temporaire, sans réseau, juste pour la configuration
    mariadbd --user=mysql --skip-networking &
    pid="$!"

    until mariadb-admin ping --silent > /dev/null 2>&1; do
        sleep 1
    done

    mariadb -u root << SQL
CREATE DATABASE IF NOT EXISTS \`${MDB_DATABASE}\`;
CREATE USER IF NOT EXISTS '${MDB_USER}'@'%' IDENTIFIED BY '${MDB_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${MDB_DATABASE}\`.* TO '${MDB_USER}'@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MDB_ROOT_PASSWORD}';
FLUSH PRIVILEGES;
SQL

    mariadb-admin -u root -p"${MDB_ROOT_PASSWORD}" shutdown
    wait "$pid"
    touch /var/lib/mysql/.inception_done
fi

# Lancement final : exec remplace le script, MariaDB devient PID 1
exec mariadbd --user=mysql --bind-address=0.0.0.0 --port=3306
