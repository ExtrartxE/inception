COMPOSE = docker compose -f srcs/docker-compose.yml

all:
	mkdir -p /home/paboute/data/mysql /home/paboute/data/wordpress
	$(COMPOSE) up -d --build

down:
	$(COMPOSE) down

re: down all

clean:
	$(COMPOSE) down -v
	docker system prune -af

fclean: clean
	sudo find /home/paboute/data -mindepth 2 -delete

.PHONY: all down re clean fclean
