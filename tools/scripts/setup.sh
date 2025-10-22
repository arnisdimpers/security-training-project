#!/bin/bash

# This script sets up the development environment for the security training project.

# Update package lists
echo "Updating package lists..."
sudo apt-get update

# Install necessary packages
echo "Installing necessary packages..."
sudo apt-get install -y git docker.io docker-compose terraform awscli

# Start Docker service
echo "Starting Docker service..."
sudo systemctl start docker
sudo systemctl enable docker

# Install Kubernetes tools
echo "Installing Kubernetes tools..."
sudo snap install kubectl --classic
sudo snap install helm --classic

# Install Node.js and npm
echo "Installing Node.js and npm..."
curl -fsSL https://deb.nodesource.com/setup_14.x | sudo -E bash -
sudo apt-get install -y nodejs

# Install Python and pip
echo "Installing Python and pip..."
sudo apt-get install -y python3 python3-pip

# Install Java
echo "Installing Java..."
sudo apt-get install -y openjdk-11-jdk

# Install Go
echo "Installing Go..."
wget https://golang.org/dl/go1.17.6.linux-amd64.tar.gz
sudo tar -C /usr/local -xzf go1.17.6.linux-amd64.tar.gz
echo "export PATH=$PATH:/usr/local/go/bin" >> ~/.profile
source ~/.profile

# Install additional tools
echo "Installing additional tools..."
npm install -g @vue/cli create-react-app

echo "Development environment setup complete!"