# Municipal Flag NFT - Docker Deployment Guide

This guide explains how to deploy the Municipal Flag NFT application using Docker on an Ubuntu VM.

## Prerequisites

- Ubuntu 20.04 or 22.04 LTS
- At least 2GB RAM
- At least 10GB free disk space
- Internet connection

## Quick Start

### 1. Clone the Repository

```bash
git clone <your-repo-url> municipal-flag-nft
cd municipal-flag-nft
```

### 2. Run Setup Script

```bash
chmod +x docker-setup.sh
./docker-setup.sh
```

This script will:
- Install Docker and Docker Compose
- Create `.env` file from template
- Set up necessary directories

### 3. Configure Environment Variables

Edit the `.env` file with your actual API keys:

```bash
nano .env
```

**Important variables to configure:**

| Variable | Description | Required |
|----------|-------------|----------|
| `HOST_IP` | Your VM's IP address | Yes |
| `ADMIN_API_KEY` | Admin panel API key | Yes |
| `CONTRACT_ADDRESS` | Deployed smart contract | Yes |
| `DEPLOYER_PRIVATE_KEY` | Wallet private key for registering flags | Yes |
| `PINATA_API_KEY` | Pinata IPFS API key | Yes |
| `PINATA_API_SECRET` | Pinata IPFS secret | Yes |
| `PINATA_JWT` | Pinata JWT token | Yes |
| `SERPAPI_API_KEY` | SerpAPI for image search | Yes |

### 4. Start the Application

```bash
docker compose up -d
```

### 5. Verify Services

```bash
# Check running containers
docker compose ps

# View logs
docker compose logs -f

# View specific service logs
docker compose logs -f backend
docker compose logs -f frontend
```

## Access the Application

| Service | URL |
|---------|-----|
| Frontend | `http://YOUR_VM_IP:3000` |
| Backend API | `http://YOUR_VM_IP:8000` |
| API Documentation | `http://YOUR_VM_IP:8000/docs` |
| Database | `localhost:5432` (internal) |

## Docker Services

The application consists of three services:

### 1. Database (PostgreSQL)
- Container: `nft-db`
- Port: 5432
- Volume: `postgres_data` (persistent)

### 2. Backend (FastAPI)
- Container: `nft-backend`
- Port: 8000
- Health check: `/health`

### 3. Frontend (React)
- Container: `nft-frontend`
- Port: 3000
- Serves production build

## Common Commands

```bash
# Start all services
docker compose up -d

# Stop all services
docker compose down

# Stop and remove volumes (reset database)
docker compose down -v

# Rebuild containers
docker compose up -d --build

# View logs
docker compose logs -f

# View specific service logs
docker compose logs -f backend

# Execute command in container
docker compose exec backend bash
docker compose exec db psql -U postgres -d municipal_flag

# Check container status
docker compose ps

# Check container resource usage
docker stats
```

## Database Management

### Access PostgreSQL

```bash
docker compose exec db psql -U postgres -d municipal_flag
```

### Backup Database

```bash
docker compose exec db pg_dump -U postgres municipal_flag > backup.sql
```

### Restore Database

```bash
cat backup.sql | docker compose exec -T db psql -U postgres -d municipal_flag
```

## Updating the Application

```bash
# Pull latest changes
git pull

# Rebuild and restart
docker compose up -d --build
```

## Troubleshooting

### Containers won't start

```bash
# Check logs for errors
docker compose logs

# Check if ports are in use
sudo netstat -tulpn | grep -E '3000|8000|5432'
```

### Database connection issues

```bash
# Check if database is healthy
docker compose ps

# Check database logs
docker compose logs db
```

### Frontend can't connect to backend

1. Verify `HOST_IP` in `.env` is correct
2. Check CORS settings in backend logs
3. Ensure both containers are on the same network:
   ```bash
   docker network ls
   docker network inspect municipal-flag-nft_nft-network
   ```

### Reset everything

```bash
# Stop and remove all containers, volumes, and networks
docker compose down -v --remove-orphans

# Remove all images
docker compose down --rmi all

# Start fresh
docker compose up -d --build
```

## Security Recommendations

1. **Change default passwords** in `.env`
2. **Use strong ADMIN_API_KEY**
3. **Keep DEPLOYER_PRIVATE_KEY secure** - this controls blockchain operations
4. **Use firewall** to restrict access:
   ```bash
   sudo ufw allow 22    # SSH
   sudo ufw allow 3000  # Frontend
   sudo ufw allow 8000  # Backend (optional, can be internal only)
   sudo ufw enable
   ```
5. **For production**, use HTTPS with nginx reverse proxy

## Environment Variables Reference

See `.env.docker` for a complete list of all available environment variables with descriptions.

## Support

For issues and questions:
- Check the logs: `docker compose logs -f`
- Review container status: `docker compose ps`
- Check health endpoints: `http://YOUR_IP:8000/health`
