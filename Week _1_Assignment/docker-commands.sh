#!/bin/bash

# Define project root (assuming script is run from project root)
PROJECT_ROOT=$(pwd)

# Create a custom bridge network
echo "Creating Docker network 'week1-network'..."
docker network create week1-network || echo "Network already exists."

# 1. Nginx Web Server (Port 8080)
echo "Starting Nginx container..."
docker run -d \
  --name week1-nginx \
  --network week1-network \
  -p 8080:80 \
  -v "$PROJECT_ROOT/html:/usr/share/nginx/html:ro" \
  nginx:alpine

# 2. PostgreSQL Database (Port 5432)
echo "Starting PostgreSQL container..."
docker run -d \
  --name week1-postgres \
  --network week1-network \
  -p 5432:5432 \
  -e POSTGRES_USER=admin \
  -e POSTGRES_PASSWORD=password123 \
  -e POSTGRES_DB=week1db \
  -v week1-postgres-data:/var/lib/postgresql/data \
  postgres:15-alpine

# 3. Redis Cache (Port 6379)
echo "Starting Redis container..."
docker run -d \
  --name week1-redis \
  --network week1-network \
  -p 6379:6379 \
  -v "$PROJECT_ROOT/redis.conf:/usr/local/etc/redis/redis.conf" \
  redis:alpine redis-server /usr/local/etc/redis/redis.conf

# 4. Node.js Application (Port 3000)
# Note: For this to work without building a custom image, we'll use a node base image 
# and mount the source code, installing dependencies at runtime (or assuming pre-installed if using a volume for node_modules? 
# Better to run npm install).
echo "Starting Node.js container..."
docker run -d \
  --name week1-node \
  --network week1-network \
  -p 3000:3000 \
  -w /app \
  -v "$PROJECT_ROOT/app:/app" \
  node:18-alpine sh -c "npm install && npm start"

# 5. Portainer UI (Port 9000)
echo "Starting Portainer container..."
# Create volume for portainer data
docker volume create week1-portainer-data
docker run -d \
  --name week1-portainer \
  --network week1-network \
  -p 9000:9000 \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -v week1-portainer-data:/data \
  portainer/portainer-ce:latest

echo "All services started!"
echo "Nginx: http://localhost:8080"
echo "PostgreSQL: localhost:5432"
echo "Redis: localhost:6379"
echo "Node.js: http://localhost:3000"
echo "Portainer: http://localhost:9000"
