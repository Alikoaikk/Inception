# User documentation

## Services
- **nginx**: the website over HTTPS (port 443)
- **wordpress**: the WordPress site and admin panel
- **mariadb**: the database

## Start / stop
```sh
make        # start
make down   # stop (data is kept)
```

## Access
- Website: **https://akoaik.42.fr** (accept the certificate warning)
- Admin panel: **https://akoaik.42.fr/wp-admin**

## Credentials
- User names: `srcs/.env`
- Passwords: `secrets/credentials.txt`, `secrets/db_password.txt`, `secrets/db_root_password.txt`

## Check it works
```sh
docker ps                                         # 3 containers "Up"
make logs                                         # live logs
docker exec wordpress wp user list --allow-root   # the 2 users
```

## More details
My Inception notes (Notion): https://spark-pantry-770.notion.site/Inception-40eb506b039380d7afadcae4fb9b010f
