#!/bin/bash

echo "Stopping existing containers..."
docker compose down

echo "Building Docker images..."
docker compose build

echo "Starting containers..."
docker compose up -d

echo "Deployment completed."

docker compose ps