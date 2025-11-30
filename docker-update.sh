#!/bin/bash

###############################################################################
# Docker Update Script
# Use this script to update the application after code changes
###############################################################################

set -e

echo "======================================"
echo "E-Ticket Update"
echo "======================================"
echo ""

GREEN='\033[0;32m'
NC='\033[0m'

# Pull latest changes (if using git)
if [ -d .git ]; then
    echo "1. Pulling latest changes from git..."
    git pull
else
    echo "1. Skipping git pull (not a git repository)"
fi

echo ""
echo "2. Putting application in maintenance mode..."
docker-compose exec -T app php artisan down

echo ""
echo "3. Rebuilding Docker images..."
docker-compose build --no-cache

echo ""
echo "4. Stopping containers..."
docker-compose down

echo ""
echo "5. Starting updated containers..."
docker-compose up -d

echo ""
echo "6. Waiting for services to be ready..."
sleep 10

echo ""
echo "7. Running database migrations..."
docker-compose exec -T app php artisan migrate --force

echo ""
echo "8. Clearing caches..."
docker-compose exec -T app php artisan cache:clear
docker-compose exec -T app php artisan config:cache
docker-compose exec -T app php artisan route:cache
docker-compose exec -T app php artisan view:cache

echo ""
echo "9. Bringing application back online..."
docker-compose exec -T app php artisan up

echo ""
echo -e "${GREEN}======================================"
echo "Update completed successfully!"
echo "======================================${NC}"
echo ""
echo "Application is running at: http://localhost:${APP_PORT:-80}"
echo ""
