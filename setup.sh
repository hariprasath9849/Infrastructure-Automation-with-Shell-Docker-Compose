#!/bin/bash
set -e

echo "Updating packages..."
sudo apt update -y

echo "Installing Docker and Docker Compose..."
sudo apt install -y docker.io docker-compose

echo "Enabling Docker service..."
sudo systemctl enable --now docker

echo "Adding user to docker group..."
sudo usermod -aG docker $USER

echo "Starting application stack with Docker Compose..."
docker-compose up -d

echo "=================================="
echo " All services are up and running "
echo "=================================="
echo "Nginx + Flask App : http://localhost:8080"
echo "Jenkins           : http://localhost:8081"
echo "Redis             : localhost:6382"
echo ""
echo "NOTE: Log out and log back in if Docker permission issues occur."
