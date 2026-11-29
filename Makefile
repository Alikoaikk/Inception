COMPOSE = docker compose -f srcs/docker-compose.yml
DATA    = /home/akoaik/data

all: up

up:
	mkdir -p $(DATA)/mariadb $(DATA)/wordpress
	$(COMPOSE) up --build -d

down:
	$(COMPOSE) down

stop:
	$(COMPOSE) stop

start:
	$(COMPOSE) start

logs:
	$(COMPOSE) logs -f

clean: down
	docker system prune -af

fclean: clean
	$(COMPOSE) down -v
	sudo rm -rf $(DATA)

re: fclean all

.PHONY: all up down stop start logs clean fclean re
