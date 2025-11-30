#!/bin/bash

###############################################################################
# Docker Environment Initialization Script
# Run this script once before first deployment
###############################################################################

set -e

echo "======================================"
echo "E-Ticket Docker Setup"
echo "======================================"
echo ""

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "Error: Docker is not installed"
    echo "Please install Docker first: https://docs.docker.com/get-docker/"
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null; then
    echo "Error: Docker Compose is not installed"
    echo "Please install Docker Compose: https://docs.docker.com/compose/install/"
    exit 1
fi

echo -e "${GREEN}✓ Docker and Docker Compose are installed${NC}"
echo ""

# Create .env file if it doesn't exist
if [ ! -f .env ]; then
    echo "Creating .env file from template..."
    cp .env.docker .env
    echo -e "${YELLOW}⚠ Please edit .env file and configure your settings${NC}"
    echo ""
else
    echo -e "${GREEN}✓ .env file already exists${NC}"
    echo ""
fi

# Create necessary directories
echo "Creating necessary directories..."
mkdir -p storage/app/public
mkdir -p storage/framework/cache
mkdir -p storage/framework/sessions
mkdir -p storage/framework/views
mkdir -p storage/logs
mkdir -p bootstrap/cache
mkdir -p public/storage

echo -e "${GREEN}✓ Directories created${NC}"
echo ""

# Set permissions
echo "Setting permissions..."
chmod -R 775 storage
chmod -R 775 bootstrap/cache

echo -e "${GREEN}✓ Permissions set${NC}"
echo ""

echo "======================================"
echo "Setup completed!"
echo "======================================"
echo ""
echo "Next steps:"
echo "1. Edit .env file with your production settings:"
echo "   nano .env"
echo ""
echo "2. Update these important values:"
echo "   - DB_PASSWORD (strong password)"
echo "   - MAIL_* (your mail server settings)"
echo "   - RECAPTCHA_SITE_KEY and RECAPTCHA_SECRET_KEY"
echo "   - APP_URL (your domain)"
echo ""
echo "3. Generate application key:"
echo "   docker-compose run --rm app php artisan key:generate"
echo ""
echo "4. Run the deployment script:"
echo "   bash deploy.sh"
echo ""
