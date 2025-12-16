#!/bin/bash
# =============================================================================
# Municipal Flag NFT - Docker Setup Script for Ubuntu
# =============================================================================
# This script installs Docker and sets up the project on Ubuntu VM
#
# Usage:
#   chmod +x docker-setup.sh
#   ./docker-setup.sh
# =============================================================================

set -e  # Exit on error

echo "=========================================="
echo "Municipal Flag NFT - Docker Setup"
echo "=========================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored messages
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running as root
if [ "$EUID" -eq 0 ]; then
    print_warning "Running as root. It's recommended to run as a regular user with sudo."
fi

# Step 1: Update system
print_status "Updating system packages..."
sudo apt-get update -y
sudo apt-get upgrade -y

# Step 2: Install required packages
print_status "Installing required packages..."
sudo apt-get install -y \
    apt-transport-https \
    ca-certificates \
    curl \
    gnupg \
    lsb-release \
    git

# Step 3: Install Docker
if ! command -v docker &> /dev/null; then
    print_status "Installing Docker..."

    # Add Docker's official GPG key
    sudo mkdir -p /etc/apt/keyrings
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

    # Set up the repository
    echo \
      "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
      $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

    # Install Docker Engine
    sudo apt-get update
    sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

    # Add current user to docker group
    sudo usermod -aG docker $USER

    print_status "Docker installed successfully!"
else
    print_status "Docker is already installed."
fi

# Step 4: Install Docker Compose (if not included)
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    print_status "Installing Docker Compose..."
    sudo apt-get install -y docker-compose-plugin
fi

# Step 5: Start and enable Docker service
print_status "Starting Docker service..."
sudo systemctl start docker
sudo systemctl enable docker

# Step 6: Create .env file from template if it doesn't exist
if [ ! -f .env ]; then
    if [ -f .env.docker ]; then
        print_status "Creating .env file from template..."
        cp .env.docker .env

        # Get the server's IP address
        SERVER_IP=$(hostname -I | awk '{print $1}')

        # Update HOST_IP in .env
        sed -i "s/HOST_IP=localhost/HOST_IP=${SERVER_IP}/" .env

        print_warning "Please edit .env file with your API keys before running docker-compose"
        print_warning "Server IP detected: ${SERVER_IP}"
    else
        print_error ".env.docker template not found!"
        exit 1
    fi
else
    print_status ".env file already exists."
fi

# Step 7: Create necessary directories
print_status "Creating necessary directories..."
mkdir -p nginx/ssl

# Step 8: Set proper permissions
print_status "Setting permissions..."
chmod 600 .env

# Print summary
echo ""
echo "=========================================="
echo "Setup Complete!"
echo "=========================================="
echo ""
print_status "Next steps:"
echo "  1. Edit .env file with your API keys:"
echo "     nano .env"
echo ""
echo "  2. Important settings to configure:"
echo "     - ADMIN_API_KEY (change from default)"
echo "     - DEPLOYER_PRIVATE_KEY (your wallet private key)"
echo "     - PINATA_API_KEY, PINATA_API_SECRET, PINATA_JWT"
echo "     - SERPAPI_API_KEY"
echo ""
echo "  3. Start the application:"
echo "     docker compose up -d"
echo ""
echo "  4. View logs:"
echo "     docker compose logs -f"
echo ""
echo "  5. Access the application:"
SERVER_IP=$(hostname -I | awk '{print $1}')
echo "     Frontend: http://${SERVER_IP}:3000"
echo "     Backend API: http://${SERVER_IP}:8000"
echo "     API Docs: http://${SERVER_IP}:8000/docs"
echo ""
print_warning "If you just installed Docker, you may need to log out and back in"
print_warning "for the docker group changes to take effect."
echo ""
