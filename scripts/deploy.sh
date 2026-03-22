#!/bin/bash
# One-click deployment script for Linux/AWS EC2 Server [Not for local development]
# chmod +x scripts/deploy.sh make sure it executable in server

echo "🚀 Starting deployment..."

# 1. Pull the latest code
echo "📦 Pulling latest code from main branch..."
git pull origin main

# 2. Build and restart Docker containers
echo "🏗️ Building and recreating containers..."
docker compose -f docker/docker-compose.yml up -d --build

# 3. Clean up dangling images to save server disk space
echo "🧹 Cleaning up old Docker images..."
docker image prune -f

# 4. Show running status
echo "✅ Deployment successful! Current status:"
docker compose -f docker/docker-compose.yml ps
