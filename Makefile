.PHONY: help init deploy update stop restart logs shell mysql redis clean

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Available targets:'
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  %-15s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

init: ## Initialize Docker environment (first time setup)
	@bash docker-init.sh

deploy: ## Deploy application
	@bash deploy.sh

update: ## Update application after code changes
	@bash docker-update.sh

build: ## Build Docker images
	docker-compose build --no-cache

up: ## Start all containers
	docker-compose up -d

stop: ## Stop all containers
	docker-compose down

restart: ## Restart all containers
	docker-compose restart

logs: ## Show application logs
	docker-compose logs -f app

logs-all: ## Show all container logs
	docker-compose logs -f

shell: ## Access application container shell
	docker-compose exec app sh

mysql: ## Access MySQL CLI
	docker-compose exec mysql mysql -u root -p

redis: ## Access Redis CLI
	docker-compose exec redis redis-cli

queue-logs: ## Show queue worker logs
	docker-compose logs -f queue

migrate: ## Run database migrations
	docker-compose exec app php artisan migrate

migrate-fresh: ## Fresh migration (WARNING: drops all tables)
	docker-compose exec app php artisan migrate:fresh --force

seed: ## Run database seeders
	docker-compose exec app php artisan db:seed

artisan: ## Run artisan command (usage: make artisan cmd="your:command")
	docker-compose exec app php artisan $(cmd)

composer: ## Run composer command (usage: make composer cmd="install")
	docker-compose exec app composer $(cmd)

cache-clear: ## Clear all caches
	docker-compose exec app php artisan cache:clear
	docker-compose exec app php artisan config:clear
	docker-compose exec app php artisan route:clear
	docker-compose exec app php artisan view:clear

cache-refresh: ## Refresh all caches
	docker-compose exec app php artisan config:cache
	docker-compose exec app php artisan route:cache
	docker-compose exec app php artisan view:cache

permissions: ## Fix storage permissions
	docker-compose exec app chown -R www-data:www-data /var/www/html/storage
	docker-compose exec app chown -R www-data:www-data /var/www/html/bootstrap/cache
	docker-compose exec app chmod -R 755 /var/www/html/storage
	docker-compose exec app chmod -R 755 /var/www/html/bootstrap/cache

test: ## Run tests
	docker-compose exec app php artisan test

clean: ## Remove all containers, volumes, and images
	docker-compose down -v --rmi all

status: ## Show container status
	docker-compose ps

stats: ## Show container resource usage
	docker stats

backup-db: ## Backup database
	docker-compose exec mysql mysqldump -u root -p$$DB_PASSWORD $$DB_DATABASE > backup_$$(date +%Y%m%d_%H%M%S).sql

restore-db: ## Restore database (usage: make restore-db file=backup.sql)
	docker-compose exec -T mysql mysql -u root -p$$DB_PASSWORD $$DB_DATABASE < $(file)
