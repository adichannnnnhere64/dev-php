PROJECT_ROOT := .

.DEFAULT_GOAL := help

help:
	@echo "Available commands:"
	@echo "  make up       - Start all containers"
	@echo "  make down     - Stop all containers"
	@echo "  make restart  - Restart all containers"
	@echo "  make logs     - Follow logs of all containers"
	@echo "  make rebuild  - Rebuild containers"
	@echo "  make shell    - Open shell in PHP container"

up:
	docker compose -f $(PROJECT_ROOT)/docker-compose.yaml up -d

down:
	docker compose -f $(PROJECT_ROOT)/docker-compose.yaml down

restart: down up

logs:
	docker compose -f $(PROJECT_ROOT)/docker-compose.yaml logs -f

rebuild:
	docker compose -f $(PROJECT_ROOT)/docker-compose.yaml build --no-cache
	docker compose -f $(PROJECT_ROOT)/docker-compose.yaml up -d --force-recreate

shell:
	docker exec -it php-fpm sh

clean:
	docker compose -f $(PROJECT_ROOT)/docker-compose.yaml down -v
