FROM alpine:3.23

RUN apk add --no-cache \
        php83 php83-fpm php83-mysqli php83-phar php83-json \
        php83-curl php83-mbstring php83-xml php83-zip php83-gd \
        php83-iconv php83-tokenizer php83-ctype php83-openssl \
        mariadb-client curl \
    && ln -sf /usr/bin/php83 /usr/bin/php \
    && curl -o /usr/local/bin/wp \
        https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x /usr/local/bin/wp \
    && mkdir -p /var/www/html

COPY conf/www.conf /etc/php83/php-fpm.d/www.conf
COPY tools/setup.sh /usr/local/bin/setup.sh
RUN chmod +x /usr/local/bin/setup.sh

WORKDIR /var/www/html

EXPOSE 9000

ENTRYPOINT ["/usr/local/bin/setup.sh"]
