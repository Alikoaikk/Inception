*This project has been created as part of the 42 curriculum by akoaik.*

# Inception

## Description
A small web infrastructure built with Docker Compose inside a VM:
**nginx** (HTTPS, port 443) → **WordPress + php-fpm** → **MariaDB**.
Each service has its own Dockerfile, built from `alpine:3.23`.

## Instructions
1. Add `127.0.0.1 akoaik.42.fr` to `/etc/hosts`.
2. Put `srcs/.env` and the files in `secrets/` (see `DEV_DOC.md`).
3. Run `make`, then open **https://akoaik.42.fr**.

`make down` stops, `make fclean` removes everything, `make re` rebuilds.

## Resources
- Docker docs: https://docs.docker.com/
- NGINX docs: https://nginx.org/en/docs/
- WP-CLI: https://developer.wordpress.org/cli/commands/
- MariaDB docs: https://mariadb.com/kb/en/documentation/

**AI usage:** Claude was used to explain concepts (Docker, PID 1, volumes,
TLS, php-fpm), guide the project step by step, help debug errors from the
logs, and check the project against the subject. Every file was tested and
understood before being kept.

## Project description
- `srcs/docker-compose.yml` builds the 3 images, one network, two volumes, secrets.
- `srcs/requirements/<service>/` holds each Dockerfile, its config (`conf/`) and setup script (`tools/`).
- Setup scripts run at start (passwords and volumes only exist then) and end with `exec`, so the service is PID 1.

**Virtual Machines vs Docker:** a VM runs a full OS with its own kernel (heavy);
a container shares the host kernel and only isolates processes (light, fast).

**Secrets vs Environment Variables:** env variables (`.env`) are visible in
`docker inspect`, so they hold only non-sensitive settings; passwords are
Docker secrets, mounted as files in `/run/secrets/`.

**Docker Network vs Host Network:** the host network shares the VM network with
no isolation; the `inception` bridge network is private, containers reach each
other by name, and only nginx publishes a port.

**Docker Volumes vs Bind Mounts:** a bind mount links any host path directly; a
named volume is managed by Docker. This project uses named volumes stored in
`/home/akoaik/data`.
