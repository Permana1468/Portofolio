#!/bin/bash

echo "Starting project cleanup and setup..."

# 1. Install dependencies if composer is available
if command -v composer &> /dev/null
then
    echo "Installing PHP dependencies..."
    composer install
else
    echo "Composer not found. Please install PHP and Composer first."
fi

# 2. Setup .env
if [ ! -f .env ]; then
    echo "Creating .env from .env.example..."
    cp .env.example .env
    php artisan key:generate
fi

# 3. Create storage link
echo "Creating storage link..."
if [ -d "public/storage" ]; then
    echo "public/storage already exists. Moving it to backup..."
    mv public/storage public/storage_backup
fi
php artisan storage:link

# 4. Frontend dependencies
if command -v npm &> /dev/null
then
    echo "Installing Node dependencies..."
    npm install
    echo "Building assets..."
    npm run build
fi

echo "Setup complete! Please make sure your database is running and configured in .env"
