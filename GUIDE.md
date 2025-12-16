# Municipal Flag NFT Game - Complete Guide

A blockchain-based collectible game where players collect NFT flags representing real-world municipal locations.

---

## Table of Contents

1. [Project Overview](#project-overview)
2. [Architecture](#architecture)
3. [Quick Start](#quick-start)
4. [Running the Project](#running-the-project)
5. [User Features](#user-features)
6. [Admin Features](#admin-features)
7. [API Reference](#api-reference)
8. [Smart Contract](#smart-contract)
9. [Configuration](#configuration)
10. [Troubleshooting](#troubleshooting)
11. [Docker Deployment](#docker-deployment)

---

## Project Overview

### What is this?

A game where users can:
- **Browse** countries, regions, and municipalities
- **Collect** flag NFTs representing real locations (Town Hall, Church, Fire Station, etc.)
- **Trade** flags through an auction system
- **Compete** on leaderboards

### Key Concepts

| Concept | Description |
|---------|-------------|
| **Flag** | A collectible representing a real location (stored in database) |
| **NFT** | The blockchain token that proves ownership (ERC-721) |
| **Category** | Standard, Plus, or Premium - affects price and rarity |
| **NFTs Required** | Some flags require multiple NFTs (1 or 3) to complete |

### Technology Stack

- **Frontend**: React + Vite + TailwindCSS
- **Backend**: FastAPI (Python) + SQLite
- **Blockchain**: Polygon Amoy Testnet (ERC-721)
- **Storage**: IPFS via Pinata
- **External APIs**: SerpAPI (location discovery), Replicate (AI images)

---

## Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                         FRONTEND                                │
│                   React + Vite (Port 5173)                      │
│  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐           │
│  │   Home   │ │Countries │ │  Flags   │ │ Profile  │           │
│  └──────────┘ └──────────┘ └──────────┘ └──────────┘           │
│         │            │            │            │                │
│         └────────────┴─────┬──────┴────────────┘                │
│                            │                                    │
│                      ┌─────▼─────┐                              │
│                      │  Web3.js  │ ◄──── MetaMask/Phantom       │
│                      └─────┬─────┘                              │
└────────────────────────────┼────────────────────────────────────┘
                             │
        ┌────────────────────┼────────────────────┐
        │                    │                    │
        ▼                    ▼                    ▼
┌───────────────┐   ┌───────────────┐   ┌───────────────┐
│   Backend     │   │   Blockchain  │   │     IPFS      │
│   FastAPI     │   │   Polygon     │   │    Pinata     │
│  (Port 8000)  │   │    Amoy       │   │               │
└───────────────┘   └───────────────┘   └───────────────┘
        │
        ▼
┌───────────────┐
│    SQLite     │
│   Database    │
└───────────────┘
```

---

## Quick Start

### Prerequisites

- Node.js 18+
- Python 3.10+
- MetaMask or Phantom wallet
- Test MATIC from [Polygon Faucet](https://faucet.polygon.technology/)

#### Install Prerequisites on Ubuntu

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install Node.js 18+
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs

# Install Python 3.10+
sudo apt install -y python3 python3-pip python3-venv

# Verify installations
node --version    # Should show v18.x.x or higher
python3 --version # Should show 3.10.x or higher
```

### 1. Clone and Setup

**Windows:**
```bash
cd municipal-flag-nft

# Backend setup
cd backend
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt

# Frontend setup
cd ../frontend
npm install
```

**Ubuntu:**
```bash
cd municipal-flag-nft

# Backend setup
cd backend
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt

# Frontend setup
cd ../frontend
npm install
```

### 2. Configure Environment

Create `backend/.env`:
```env
# Database
DATABASE_URL=sqlite:///./nft_game.db

# Admin
ADMIN_API_KEY=your-secret-admin-key

# Blockchain
CONTRACT_ADDRESS=0x4c8019631F4025B70cbF7C8713734dc4904dBdcE
POLYGON_AMOY_RPC_URL=https://rpc-amoy.polygon.technology

# IPFS (Pinata)
PINATA_API_KEY=your-pinata-key
PINATA_API_SECRET=your-pinata-secret
PINATA_JWT=your-pinata-jwt

# Location Discovery
SERPAPI_API_KEY=your-serpapi-key

# AI Image Generation (optional)
REPLICATE_API_TOKEN=your-replicate-token
```

Create `frontend/.env`:
```env
VITE_API_URL=http://localhost:8000/api
VITE_CONTRACT_ADDRESS=0x4c8019631F4025B70cbF7C8713734dc4904dBdcE
VITE_IPFS_GATEWAY=https://gateway.pinata.cloud/ipfs
```

### 3. Run

**Windows:**
```bash
# Terminal 1: Backend
cd backend
venv\Scripts\activate
python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000

# Terminal 2: Frontend
cd frontend
npm run dev
```

**Ubuntu:**
```bash
# Terminal 1: Backend
cd backend
source venv/bin/activate
python3 -m uvicorn main:app --reload --host 0.0.0.0 --port 8000

# Terminal 2: Frontend
cd frontend
npm run dev
```

### 4. Access

- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:8000
- **API Docs (Swagger)**: http://localhost:8000/docs

---

## Running the Project

### Backend

**Windows:**
```bash
cd backend
venv\Scripts\activate
python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

**Ubuntu:**
```bash
cd backend
source venv/bin/activate
python3 -m uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

**What you'll see:**
```
INFO:     Uvicorn running on http://0.0.0.0:8000
INFO:     Started reloader process
INFO:     Started server process
INFO:     Application startup complete.
Database tables created successfully!
```

### Frontend

```bash
cd frontend
npm run dev
```

**What you'll see:**
```
  VITE v5.x.x  ready in xxx ms

  ➜  Local:   http://localhost:5173/
  ➜  Network: http://192.168.x.x:5173/
```

### Seed Demo Data

To populate the database with demo countries/regions/municipalities:

**Windows:**
```bash
cd backend
venv\Scripts\activate
python seed_data.py
```

**Ubuntu:**
```bash
cd backend
source venv/bin/activate
python3 seed_data.py
```

---

## User Features

### Home Page
![Home](docs/screenshots/home.png)

- Welcome message
- Quick navigation to countries
- Connect wallet button

### Countries Browser
- List of all available countries
- Click to view regions within each country

### Flag Collection
- Browse flags by municipality
- See flag details: name, location type, category, price
- View ownership status

### Flag Detail Page

When viewing a flag, users see:
- **Flag image** (from IPFS)
- **Location info**: Municipality, Region, Country
- **Category badge**: Standard (blue), Plus (gold), Premium (purple)
- **NFT Status**: Available, First Claimed, Complete
- **Price**: In MATIC (with discounts for Plus/Premium holders)

**Actions:**
- **Claim First NFT** (FREE) - Available if first NFT not claimed
- **Purchase Second NFT** - Available after first is claimed

### Profile Page

Shows user's:
- Wallet address
- Owned flags
- Reputation score
- **Create Auction** button for owned flags

### Auctions

- Browse active auctions
- Place bids (must be higher than current + min_price)
- **Buyout** option for instant purchase
- Category-based tie-breaking (Premium > Plus > Standard)

---

## Admin Features

### Access Admin Endpoints

All admin endpoints require the `X-Admin-API-Key` header:
```
X-Admin-API-Key: your-secret-admin-key
```

### Location Discovery (SerpAPI)

**Discover locations in a city:**
```
GET /api/admin/serpapi/discover-municipality?municipality_name=Barcelona&country_name=Spain
```

**Response:**
```json
{
  "municipality": "Barcelona",
  "country": "Spain",
  "total_locations_found": 24,
  "results": {
    "Town Hall": [
      {"title": "Ajuntament de Barcelona", "latitude": 41.382, "longitude": 2.177}
    ],
    "Fire Station": [...],
    "Church": [...]
  }
}
```

### Image Search

**Search Google Images:**
```
GET /api/admin/serpapi/images?query=Barcelona%20Town%20Hall%20building&limit=5
```

**Response:**
```json
{
  "query": "Barcelona Town Hall building",
  "count": 5,
  "images": [
    {
      "url": "https://...",
      "thumbnail": "https://...",
      "title": "Ajuntament de Barcelona",
      "width": 1200,
      "height": 800
    }
  ]
}
```

### AI Flag Generation

**Generate flag from image:**
```
POST /api/admin/serpapi/generate-flag-from-image?image_url=URL&flag_name=Barcelona%20Town%20Hall&location_type=Town%20Hall
```

**Response:**
```json
{
  "success": true,
  "flag_name": "Barcelona Town Hall",
  "flag_image_base64": "iVBORw0KGgo...",
  "message": "Flag generated successfully"
}
```

### Create Flag NFT

**Full workflow endpoint:**
```
POST /api/admin/nft-from-coordinates
{
  "municipality_id": 1,
  "latitude": 41.382,
  "longitude": 2.177,
  "location_type": "Town Hall",
  "category": "premium",
  "nfts_required": 3
}
```

---

## API Reference

### Public Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/countries` | List all countries |
| GET | `/api/countries/{id}` | Country details with regions |
| GET | `/api/regions/{id}` | Region details with municipalities |
| GET | `/api/municipalities/{id}` | Municipality details with flags |
| GET | `/api/flags` | List all flags |
| GET | `/api/flags/{id}` | Flag details |
| GET | `/api/auctions` | List active auctions |
| GET | `/api/auctions/{id}` | Auction details with bids |
| POST | `/api/auctions` | Create auction (requires ownership) |
| POST | `/api/auctions/{id}/bid` | Place bid |
| POST | `/api/auctions/{id}/buyout` | Instant buyout |
| GET | `/api/users/{wallet}/profile` | User profile |
| GET | `/api/rankings` | Leaderboard |

### Admin Endpoints (require X-Admin-API-Key)

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/admin/countries` | Create country |
| POST | `/api/admin/regions` | Create region |
| POST | `/api/admin/municipalities` | Create municipality |
| POST | `/api/admin/flags` | Create flag |
| GET | `/api/admin/serpapi/discover` | Discover locations |
| GET | `/api/admin/serpapi/images` | Search images |
| POST | `/api/admin/serpapi/generate-flag-from-image` | AI flag generation |
| POST | `/api/admin/nft-from-coordinates` | Full NFT creation workflow |

---

## Smart Contract

### Contract Address
```
Polygon Amoy: 0x4c8019631F4025B70cbF7C8713734dc4904dBdcE
```

### Key Functions

```solidity
// Claim first NFT (FREE)
function claimFirstNFT(uint256 flagId) external

// Purchase second NFT (requires payment)
function purchaseSecondNFT(uint256 flagId) external payable

// Get flag pair info
function flagPairs(uint256 flagId) returns (FlagPair)

// Check user discount status
function userHasPlus(address user) returns (bool)
function userHasPremium(address user) returns (bool)
```

### Categories and Pricing

| Category | Base Price | Plus Discount | Premium Discount |
|----------|-----------|---------------|------------------|
| Standard | 0.01 MATIC | 50% | 75% |
| Plus | 0.02 MATIC | 50% | 75% |
| Premium | 0.05 MATIC | 50% | 75% |

### Register New Flags

```bash
cd contracts
npx hardhat run scripts/register-flags.js --network amoy
```

---

## Configuration

### Backend Settings (config.py)

```python
# Database
database_url = "sqlite:///./nft_game.db"

# Admin
admin_api_key = "change-this-key"

# Blockchain
contract_address = "0x..."
polygon_amoy_rpc_url = "https://rpc-amoy.polygon.technology"

# IPFS
pinata_api_key = ""
pinata_api_secret = ""
pinata_jwt = ""

# External APIs
serpapi_api_key = ""
replicate_api_token = ""

# Game Settings
flags_per_municipality = 8
default_standard_price = 0.01
default_plus_price = 0.02
default_premium_price = 0.05
```

### Frontend Settings (config.js)

```javascript
export default {
  apiUrl: import.meta.env.VITE_API_URL,
  contractAddress: import.meta.env.VITE_CONTRACT_ADDRESS,
  ipfsGateway: import.meta.env.VITE_IPFS_GATEWAY,
  networkConfig: {
    chainId: '0x13882',  // Polygon Amoy
    chainName: 'Polygon Amoy Testnet',
    rpcUrls: ['https://rpc-amoy.polygon.technology'],
  }
}
```

---

## Troubleshooting

### Common Issues

**1. "No wallet installed"**
- Install MetaMask or Phantom browser extension
- Refresh the page after installation

**2. "Wrong network"**
- Click "Switch Network" when prompted
- Or manually add Polygon Amoy in wallet settings

**3. "422 Unprocessable Entity" on auction creation**
- Ensure you own the flag you're trying to auction
- Check that all required fields are provided

**4. Backend not picking up changes**

*Windows:*
- Kill all Python processes: `taskkill /F /IM python.exe`
- Clear pycache: `rmdir /s /q __pycache__`
- Restart server

*Ubuntu:*
- Kill all Python processes: `pkill -f uvicorn` or `killall python3`
- Clear pycache: `find . -type d -name __pycache__ -exec rm -rf {} +`
- Restart server

**5. CORS errors**
- Check backend is running on port 8000
- Verify CORS_ORIGINS in config includes frontend URL

**6. Contract call fails**
- Ensure you have test MATIC for gas
- Check contract address matches deployment
- Verify flag is registered in contract

### Get Test MATIC

1. Go to [Polygon Faucet](https://faucet.polygon.technology/)
2. Select "Amoy" network
3. Enter your wallet address
4. Request tokens

### Logs

**Backend logs:** Check terminal running uvicorn
**Frontend logs:** Browser Developer Console (F12)
**Contract logs:** [Polygonscan Amoy](https://amoy.polygonscan.com/)

---

## Project Structure

```
municipal-flag-nft/
├── backend/
│   ├── main.py              # FastAPI app entry point
│   ├── config.py            # Configuration settings
│   ├── database.py          # SQLAlchemy setup
│   ├── models.py            # Database models
│   ├── schemas.py           # Pydantic schemas
│   ├── seed_data.py         # Demo data seeder
│   ├── routers/
│   │   ├── countries.py     # Country endpoints
│   │   ├── regions.py       # Region endpoints
│   │   ├── municipalities.py# Municipality endpoints
│   │   ├── flags.py         # Flag endpoints
│   │   ├── users.py         # User endpoints
│   │   ├── auctions.py      # Auction endpoints
│   │   └── admin.py         # Admin endpoints
│   └── services/
│       ├── ai.py            # AI image generation
│       ├── ipfs.py          # IPFS/Pinata upload
│       ├── serpapi.py       # Location discovery
│       └── google_maps.py   # Street View
│
├── frontend/
│   ├── src/
│   │   ├── App.jsx          # Main React component
│   │   ├── config.js        # Frontend config
│   │   ├── pages/           # Page components
│   │   ├── components/      # Reusable components
│   │   └── services/
│   │       ├── api.js       # Backend API client
│   │       └── web3.js      # Blockchain interactions
│   └── index.html
│
├── contracts/
│   ├── contracts/
│   │   └── MunicipalFlagNFT.sol  # ERC-721 contract
│   ├── scripts/
│   │   ├── deploy.js        # Deploy script
│   │   └── register-flags.js# Flag registration
│   └── hardhat.config.js
│
└── docs/                    # Documentation
```

---

## Docker Deployment

### Prerequisites

- Docker 20.10+
- Docker Compose 2.0+

#### Install Docker on Ubuntu

```bash
# Update system
sudo apt update

# Install prerequisites
sudo apt install -y apt-transport-https ca-certificates curl software-properties-common

# Add Docker GPG key
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg

# Add Docker repository
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Install Docker
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

# Add your user to docker group (to run without sudo)
sudo usermod -aG docker $USER
newgrp docker

# Verify installation
docker --version
docker compose version
```

### Quick Start with Docker

```bash
cd municipal-flag-nft

# Create .env file from template
cp .env.example .env
# Edit .env with your API keys and settings

# Start development environment
docker-compose up -d

# View logs
docker-compose logs -f

# Stop all services
docker-compose down
```

### Development Mode

Starts PostgreSQL, FastAPI backend, and Vite dev server with hot-reload:

```bash
docker-compose up -d
```

**Services:**
| Service | URL | Description |
|---------|-----|-------------|
| Frontend | http://localhost:5173 | React + Vite dev server |
| Backend | http://localhost:8000 | FastAPI server |
| API Docs | http://localhost:8000/docs | Swagger UI |
| Database | localhost:5432 | PostgreSQL |

### Production Mode

Starts all services with Nginx reverse proxy:

```bash
docker-compose --profile production up -d
```

**Production URLs:**
| Service | URL |
|---------|-----|
| Application | http://localhost (port 80) |
| API | http://localhost/api |
| Swagger Docs | http://localhost/docs |

### Docker Commands Reference

```bash
# Build without cache
docker-compose build --no-cache

# Restart specific service
docker-compose restart backend

# View logs for specific service
docker-compose logs -f backend

# Execute command in container
docker-compose exec backend python seed_data.py

# Reset database (destroys all data)
docker-compose down -v
docker-compose up -d

# Check container status
docker-compose ps

# Shell into container
docker-compose exec backend bash
docker-compose exec frontend sh
```

### Environment Variables for Docker

Create a `.env` file in the project root:

```env
# Database
DB_USER=postgres
DB_PASSWORD=your-secure-password
DB_NAME=municipal_flag

# Application
ENVIRONMENT=production
DEBUG=false
ADMIN_API_KEY=your-secure-admin-key

# Blockchain
CONTRACT_ADDRESS=0x4c8019631F4025B70cbF7C8713734dc4904dBdcE
POLYGON_AMOY_RPC_URL=https://rpc-amoy.polygon.technology

# IPFS (Pinata)
PINATA_API_KEY=your-key
PINATA_API_SECRET=your-secret
PINATA_JWT=your-jwt

# External APIs
SERPAPI_API_KEY=your-serpapi-key
REPLICATE_API_TOKEN=your-replicate-token
GOOGLE_MAPS_API_KEY=your-google-maps-key
```

### SSL/HTTPS (Production)

For production with SSL:

1. Place certificates in `nginx/ssl/`:
   - `fullchain.pem`
   - `privkey.pem`

2. Uncomment HTTPS server block in `nginx/nginx.conf`

3. Update nginx.conf to redirect HTTP to HTTPS

### Docker Compose Services

| Service | Image | Port | Description |
|---------|-------|------|-------------|
| db | postgres:15-alpine | 5432 | PostgreSQL database |
| backend | ./backend | 8000 | FastAPI application |
| frontend | ./frontend (dev) | 5173 | Vite dev server |
| frontend-prod | ./frontend (prod) | 3000→8080 | Production build |
| nginx | nginx:alpine | 80, 443 | Reverse proxy |

### Ubuntu VM Configuration

#### Open Firewall Ports

```bash
# Allow HTTP and HTTPS
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp

# Allow development ports (optional, for external access)
sudo ufw allow 5173/tcp   # Frontend dev server
sudo ufw allow 8000/tcp   # Backend API

# Enable firewall
sudo ufw enable
sudo ufw status
```

#### Run as Background Service (systemd)

Create a systemd service to run Docker Compose on boot:

```bash
# Create service file
sudo nano /etc/systemd/system/municipal-flag-nft.service
```

Add the following content:

```ini
[Unit]
Description=Municipal Flag NFT Docker Compose
Requires=docker.service
After=docker.service

[Service]
Type=oneshot
RemainAfterExit=yes
WorkingDirectory=/home/YOUR_USER/municipal-flag-nft
ExecStart=/usr/bin/docker compose --profile production up -d
ExecStop=/usr/bin/docker compose down
User=YOUR_USER

[Install]
WantedBy=multi-user.target
```

Enable and start the service:

```bash
# Replace YOUR_USER with your actual username
sudo sed -i 's/YOUR_USER/'"$USER"'/g' /etc/systemd/system/municipal-flag-nft.service

# Reload systemd
sudo systemctl daemon-reload

# Enable on boot
sudo systemctl enable municipal-flag-nft

# Start now
sudo systemctl start municipal-flag-nft

# Check status
sudo systemctl status municipal-flag-nft
```

#### View Logs on Ubuntu

```bash
# View all container logs
docker compose logs -f

# View specific service logs
docker compose logs -f backend
docker compose logs -f frontend

# View last 100 lines
docker compose logs --tail=100 backend

# View systemd service logs
journalctl -u municipal-flag-nft -f
```

#### Backup Database on Ubuntu

```bash
# Backup PostgreSQL database
docker compose exec db pg_dump -U postgres municipal_flag > backup_$(date +%Y%m%d_%H%M%S).sql

# Restore from backup
docker compose exec -T db psql -U postgres municipal_flag < backup_20241215_120000.sql
```

---

## Support

- **Issues**: https://github.com/anthropics/claude-code/issues
- **Telegram**: https://t.me/MunicipalFlagNFT

---

*Last updated: December 2024 (Updated with Ubuntu/VM instructions)*
