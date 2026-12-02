#!/bin/bash
set -e

# Purpose: Build the Experiment 6 Docker network.
# Assumption: Docker Engine is running inside WSL Ubuntu.
# Limitation: Container names and subnet must be available.
# Fallback: If creation fails, inspect the error before retrying.

# Create a private user-defined bridge network.
sudo docker network create \
  --driver bridge \
  --subnet 10.66.6.0/24 \
  exp6net

# Start two Alpine containers on the custom bridge.
sudo docker run -d --name container-a --network-alias a \
  --network exp6net alpine:3.20 sleep infinity

sudo docker run -d --name container-b --network-alias b \
  --network exp6net alpine:3.20 sleep infinity

# Start container c on the default Docker bridge.
sudo docker run -d --name container-c \
  --network bridge alpine:3.20 sleep infinity

# Start the web server and publish port 8080 locally.
sudo docker run -d --name web \
  --network exp6net \
  -p 127.0.0.1:8080:80 nginx:1.27-alpine

# Verify the running containers and network configuration.
echo "=== Running containers ==="
sudo docker ps

echo "=== Custom network ==="
sudo docker network inspect exp6net

echo "=== Default bridge ==="
sudo docker network inspect bridge


