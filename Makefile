# Переменные
COMPOSE = docker compose
COMPOSE_DEV = docker compose -f docker-compose.dev.yml

.PHONY: up down restart build dev logs clean help

# По умолчанию выводит помощь
help:
	@echo "Доступные команды:"
	@echo "  make up      - Запустить PRODUCTION в фоновом режиме"
	@echo "  make down    - Остановить и удалить контейнеры"
	@echo "  make restart - Пересобрать и перезапустить PRODUCTION (применит изменения)"
	@echo "  make dev     - Запустить DEVELOPMENT (с хот-релоадом)"
	@echo "  make logs    - Посмотреть логи контейнера"
	@echo "  make clean   - Удалить неиспользуемые Docker-ресурсы и очистить кэш"

# --- PRODUCTION ---
up:
	$(COMPOSE) up -d

down:
	$(COMPOSE) down

# Главная команда для продакшна: пересборка и запуск при изменении кода
restart:
	$(COMPOSE) up -d --build

# --- DEVELOPMENT ---
dev:
	$(COMPOSE_DEV) up --build

# --- УТИЛИТЫ ---
logs:
	$(COMPOSE) logs -f web

clean:
	$(COMPOSE) down --volumes --remove-orphans
	docker system prune -f
