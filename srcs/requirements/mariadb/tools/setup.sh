#!/bin/sh

set -e

if [ -z "$MYSQL_DATABASE" ] || [ -z "$MYSQL_USER" ]; then
    echo "Error: MYSQL_DATABASE or MYSQL_USER is missing in .env"
    exit 1
fi

if [ ! -s /run/secrets/db_password ] || [ ! -s /run/secrets/db_root_password ]; then
    echo "Error: a password secret is missing or empty"
    exit 1
fi

DB_PASSWORD=$(cat /run/secrets/db_password)
DB_ROOT_PASSWORD=$(cat /run/secrets/db_root_password)

chown -R mysql:mysql /var/lib/mysql /run/mysqld

if [ ! -f /var/lib/mysql/.setup_done ]; then

    rm -rf /var/lib/mysql/*

    mariadb-install-db --user=mysql --datadir=/var/lib/mysql > /dev/null

    mariadbd --user=mysql --bootstrap << EOF

    USE mysql;
    FLUSH PRIVILEGES;
    DELETE FROM mysql.user WHERE user='';
    DROP DATABASE IF EXISTS test;
    DELETE FROM mysql.db WHERE Db LIKE 'test%';
    CREATE DATABASE IF NOT EXISTS ${MYSQL_DATABASE};
    CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';
    GRANT ALL PRIVILEGES ON ${MYSQL_DATABASE}.* TO '${MYSQL_USER}'@'%';
    ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';
    FLUSH PRIVILEGES;
EOF

    touch /var/lib/mysql/.setup_done
fi

exec mariadbd --user=mysql
