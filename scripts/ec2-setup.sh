#!/usr/bin/env bash
set -e

echo " Setting up AWS EC2 Server for Docker CI/CD "


echo "[1/5] Updating system package index..."
sudo apt-get update -y
sudo apt-get install -y ca-certificates curl gnupg lsb-release

echo "[2/5] Adding Docker official repository..."
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg --yes
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

echo "[3/5] Installing Docker engine..."
sudo apt-get update -y
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "[4/5] Starting and enabling Docker service..."
sudo systemctl enable docker
sudo systemctl start docker

echo "[5/5] Granting Docker permissions to current user ($USER)..."
sudo usermod -aG docker $USER

echo " Docker setup complete!                      "
echo " IMPORTANT: Run 'newgrp docker' or logout and"
echo " re-SSH to apply group permissions.         "

