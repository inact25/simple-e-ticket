#!/bin/bash

###############################################################################
# E-Ticket Production Deployment Script
# This script handles the deployment of the E-Ticket application using Docker
###############################################################################

set -e  # Exit on error

echo "======================================"
echo "E-Ticket Production Deployment"
echo "======================================"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if .env file exists
if [ ! -f .env ]; then
    echo -e "${RED}Error: .env file not found!${NC}"
    echo "Please copy .env.docker to .env and configure it:"
    echo "  cp .env.docker .env"
    echo "  nano .env"
    exit 1
fi

# Check if APP_KEY is set
if grep -q "APP_KEY=$" .env || grep -q "APP_KEY=\"\"" .env; then
    echo -e "${YELLOW}Warning: APP_KEY is not set!${NC}"
    echo "Generating application key..."
    docker-compose run --rm app php artisan key:generate
fi

echo "1. Building Docker images..."
docker-compose build --no-cache

echo ""
echo "2. Starting containers..."
docker-compose up -d

echo ""
echo "3. Waiting for MySQL to be ready..."
sleep 10

echo ""
echo "4. Running database migrations..."
docker-compose exec -T app php artisan migrate --force

echo ""
echo "5. Creating storage link..."
docker-compose exec -T app php artisan storage:link

echo ""
echo "6. Clearing and caching configuration..."
docker-compose exec -T app php artisan config:cache
docker-compose exec -T app php artisan route:cache
docker-compose exec -T app php artisan view:cache

echo ""
echo "7. Setting permissions..."
docker-compose exec -T app chown -R www-data:www-data /var/www/html/storage
docker-compose exec -T app chown -R www-data:www-data /var/www/html/bootstrap/cache
docker-compose exec -T app chmod -R 755 /var/www/html/storage
docker-compose exec -T app chmod -R 755 /var/www/html/bootstrap/cache

echo ""
echo -e "${GREEN}======================================"
echo "Deployment completed successfully!"
echo "======================================${NC}"
echo ""
echo "Application is now running at: http://localhost:${APP_PORT:-80}"
echo ""
echo "To view logs:"
echo "  docker-compose logs -f app"
echo ""
echo "To access the application container:"
echo "  docker-compose exec app sh"
echo ""
echo "To stop the application:"
echo "  docker-compose down"
echo ""
echo "To stop and remove all data:"
echo "  docker-compose down -v"
echo ""
