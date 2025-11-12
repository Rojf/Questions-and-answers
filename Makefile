.PHONY: all help test clean up down

DOCKER_COMPOSE=docker compose
DOCKER_COMPOSE_FILE=deployment/docker-compose.dev.yml

help:
	@echo "Targets:"
	@echo "  make test         – запуск pytest по всем сервисам"
	@echo "  make up|down      – docker compose up/down"
	@echo "  make req          - Записать зависимости в requirements/-dev"

up:
	$(DOCKER_COMPOSE) --env-file ./.env -f $(DOCKER_COMPOSE_FILE) up -d

down:
	$(DOCKER_COMPOSE) -f $(DOCKER_COMPOSE_FILE) down

req:
	poetry export -f requirements.txt -o requirements.txt --without-hashes
	poetry export -f requirements.txt -o requirements-dev.txt --with dev --without-hashes
