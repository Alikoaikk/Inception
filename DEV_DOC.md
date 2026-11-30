# Developer documentation

## Setup from scratch
1. Install `docker`, `docker compose`, `make` on the VM.
2. Add `127.0.0.1 akoaik.42.fr` to `/etc/hosts`.
3. `srcs/.env` and `secrets/` are ignored by git: create them by hand.
4. Settings go in `srcs/.env` (domain, database name, user names).
5. Create the secrets in `secrets/`:
   - `db_password.txt`: database user password
   - `db_root_password.txt`: database root password
   - `credentials.txt`:
     ```
     WP_ADMIN_PASSWORD=...
     WP_USER_PASSWORD=...
     ```

## Build and launch
```sh
make        # creates /home/akoaik/data/*, builds and starts with docker compose
make re     # full rebuild from zero
```

## Manage containers and volumes
```sh
make down / make stop / make start / make logs
make fclean                       # removes containers, images, volumes and data
docker ps                         # running containers
docker exec -it <service> sh      # shell inside a container
docker volume ls                  # volumes
```

## Data and persistence
| Volume           | In the container | On the VM                     |
|------------------|------------------|-------------------------------|
| `mariadb_data`   | `/var/lib/mysql` | `/home/akoaik/data/mariadb`   |
| `wordpress_data` | `/var/www/html`  | `/home/akoaik/data/wordpress` |

Data survives `make down`; only `make fclean` deletes it.

## More details
My Inception notes (Notion): https://spark-pantry-770.notion.site/Inception-40eb506b039380d7afadcae4fb9b010f
