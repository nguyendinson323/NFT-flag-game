# Smart Contract Commands

## Setup

```bash
cd contracts
npm install
```

Create `.env` file:
```bash
CONTRACT_ADDRESS=0x4c8019631F4025B70cbF7C8713734dc4904dBdcE
DEPLOYER_PRIVATE_KEY=your_private_key_without_0x
POLYGON_AMOY_RPC_URL=https://rpc-amoy.polygon.technology
DEFAULT_STANDARD_PRICE=0.01
DEFAULT_PLUS_PRICE=0.02
DEFAULT_PREMIUM_PRICE=0.05
```

## Compile

```bash
npx hardhat compile
```

## Test

```bash
npx hardhat test
```

## Deploy

### Local Network (for testing)
```bash
# Terminal 1 - Start local node
npx hardhat node

# Terminal 2 - Deploy
npx hardhat run scripts/deploy.js --network localhost
```

### Polygon Amoy Testnet
```bash
npx hardhat run scripts/deploy.js --network amoy
```

## Verify Contract

```bash
npx hardhat verify --network amoy YOUR_CONTRACT_ADDRESS
```

## Register Flag on Blockchain

Edit `scripts/register-flag.js` and update:
```javascript
const FLAG_ID = 67;        // Your flag ID
const CATEGORY = 0;        // 0=Standard, 1=Plus, 2=Premium
```

Run:
```bash
npx hardhat run scripts/register-flag.js --network amoy
```

## Hardhat Console

```bash
# Local
npx hardhat console

# Amoy testnet
npx hardhat console --network amoy
```

Example commands in console:
```javascript
const contract = await ethers.getContractAt("MunicipalFlagNFT", "0x4c80...");
const info = await contract.getFlagInfo(1);
console.log(info);
```

## Common Issues

**Error: "insufficient funds"**
- Get test MATIC from faucet: https://faucet.polygon.technology

**Error: "nonce too high"**
- Reset MetaMask account or wait a few minutes

**Error: "contract not found"**
- Check CONTRACT_ADDRESS in .env
- Verify you're on correct network

Done!
