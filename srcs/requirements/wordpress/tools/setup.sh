#!/bin/sh

set -e


if [ -z "$MYSQL_DATABASE" ] || [ -z "$MYSQL_USER" ] || [ -z "$DOMAIN_NAME" ] \
   || [ -z "$WP_ADMIN_USER" ] || [ -z "$WP_USER" ]; then
    echo "Error: a value is missing in .env"
    exit 1
fi


if [ ! -s /run/secrets/db_password ] || [ ! -s /run/secrets/credentials ]; then
    echo "Error: a secret file is missing or empty"
    exit 1
fi

DB_PASSWORD=$(cat /run/secrets/db_password)
. /run/secrets/credentials


tries=0
while ! mariadb-admin ping -h mariadb -u "$MYSQL_USER" -p"$DB_PASSWORD" --silent > /dev/null 2>&1; do
    tries=$((tries + 1))
    if [ "$tries" -ge 30 ]; then
        echo "Error: MariaDB is not reachable after 30 tries"
        exit 1
    fi
    echo "Waiting for MariaDB..."
    sleep 2
done


if [ ! -f wp-config.php ]; then

    php -d memory_limit=512M /usr/local/bin/wp core download --allow-root

    wp config create --allow-root \
        --dbname="$MYSQL_DATABASE" \
        --dbuser="$MYSQL_USER" \
        --dbpass="$DB_PASSWORD" \
        --dbhost=mariadb:3306

    wp core install --allow-root \
        --url="https://$DOMAIN_NAME" \
        --title="$WP_TITLE" \
        --admin_user="$WP_ADMIN_USER" \
        --admin_password="$WP_ADMIN_PASSWORD" \
        --admin_email="$WP_ADMIN_EMAIL" \
        --skip-email

    wp user create --allow-root "$WP_USER" "$WP_USER_EMAIL" \
        --role=author \
        --user_pass="$WP_USER_PASSWORD"
fi


chown -R nobody:nobody /var/www/html

exec php-fpm83 -F
