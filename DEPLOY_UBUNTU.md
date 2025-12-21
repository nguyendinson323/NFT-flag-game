# Deploy Backend on Ubuntu - Quick Guide

## Prerequisites
- Ubuntu 20.04/22.04
- 2GB RAM minimum
- SSH access

## Quick Install (5 minutes)

### 1. Install Dependencies
```bash
sudo apt update && sudo apt install -y python3.11 python3.11-venv postgresql nodejs npm git
```

### 2. Setup Database
```bash
sudo -u postgres psql -c "CREATE DATABASE municipal_flag;"
sudo -u postgres psql -c "CREATE USER nft_user WITH PASSWORD 'yourpassword';"
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE municipal_flag TO nft_user;"
```

### 3. Clone & Configure
```bash
cd ~
git clone <YOUR_REPO_URL> municipal-flag-nft
cd municipal-flag-nft/backend
python3.11 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

### 4. Create .env File
```bash
nano .env
```

Paste this (update values):
```bash
DATABASE_URL=postgresql://nft_user:yourpassword@localhost/municipal_flag
CONTRACT_ADDRESS=0x4c8019631F4025B70cbF7C8713734dc4904dBdcE
DEPLOYER_PRIVATE_KEY=your_private_key_without_0x
POLYGON_AMOY_RPC_URL=https://rpc-amoy.polygon.technology
PINATA_API_KEY=your_key
PINATA_API_SECRET=your_secret
PINATA_JWT=your_jwt
SERPAPI_API_KEY=your_key
ADMIN_API_KEY=your_secure_key
DEFAULT_STANDARD_PRICE=0.01
DEFAULT_PLUS_PRICE=0.02
DEFAULT_PREMIUM_PRICE=0.05
```

Save: `Ctrl+O`, `Enter`, `Ctrl+X`

### 5. Setup Hardhat
```bash
cd ../contracts
npm install
cp ../backend/.env .env
npx hardhat compile
```

### 6. Run Backend
```bash
cd ../backend
source venv/bin/activate
uvicorn main:app --host 0.0.0.0 --port 8000
```

Open browser: `http://YOUR_SERVER_IP:8000/docs`

## Production Mode (Auto-restart)

Create systemd service:
```bash
sudo nano /etc/systemd/system/nft-backend.service
```

Paste (replace `YOUR_USERNAME`):
```ini
[Unit]
Description=NFT Backend
After=network.target postgresql.service

[Service]
Type=simple
User=YOUR_USERNAME
WorkingDirectory=/home/YOUR_USERNAME/municipal-flag-nft/backend
Environment="PATH=/home/YOUR_USERNAME/municipal-flag-nft/backend/venv/bin"
ExecStart=/home/YOUR_USERNAME/municipal-flag-nft/backend/venv/bin/uvicorn main:app --host 0.0.0.0 --port 8000
Restart=always

[Install]
WantedBy=multi-user.target
```

Enable & start:
```bash
sudo systemctl daemon-reload
sudo systemctl enable nft-backend
sudo systemctl start nft-backend
sudo systemctl status nft-backend
```

## Firewall
```bash
sudo ufw allow 22/tcp
sudo ufw allow 8000/tcp
sudo ufw enable
```

## Useful Commands

```bash
# View logs
sudo journalctl -u nft-backend -f

# Restart
sudo systemctl restart nft-backend

# Stop
sudo systemctl stop nft-backend

# DB backup
pg_dump -U nft_user municipal_flag > backup.sql
```

Done!
