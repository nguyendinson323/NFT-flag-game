# Fresh Start Guide - Municipal Flag NFT

## The Correct Workflow

This guide explains the **correct order of operations** to start fresh with the Municipal Flag NFT project.

---

## Understanding the System Flow

```
┌─────────────────────────────────────────────────────────────┐
│  AI GENERATOR (ai-generator/)                                │
│  - Generates flag images                                     │
│  - Uploads to Pinata IPFS → Gets IPFS hashes                │
│  - Saves metadata with IPFS hashes to metadata/*.json       │
└───────────────────┬─────────────────────────────────────────┘
                    │ Metadata files with IPFS hashes
                    ▼
┌─────────────────────────────────────────────────────────────┐
│  DATABASE RESET (backend/)                                   │
│  - Reads metadata/*.json files                              │
│  - Drops old database tables                                │
│  - Creates fresh tables                                      │
│  - Seeds database with IPFS hashes from metadata           │
└───────────────────┬─────────────────────────────────────────┘
                    │ Database with proper IPFS references
                    ▼
┌─────────────────────────────────────────────────────────────┐
│  BACKEND SERVER (backend/)                                   │
│  - Serves flag data with IPFS hashes to frontend           │
└───────────────────┬─────────────────────────────────────────┘
                    │ API endpoints
                    ▼
┌─────────────────────────────────────────────────────────────┐
│  FRONTEND (frontend/)                                        │
│  - Displays flags with images from IPFS                    │
│  - Handles wallet connections & NFT claims                  │
└─────────────────────────────────────────────────────────────┘
```

---

## Step-by-Step: Complete Fresh Start

### Prerequisites

1. **Stop the backend server** if running (Ctrl+C in the terminal)
2. **Have Pinata credentials** ready (optional, but recommended)
   - Get free API key from https://pinata.cloud
   - Add to `.env` file: `PINATA_JWT=your_jwt_here`

---

### Step 1: Generate Images & Upload to IPFS

```bash
cd ai-generator
python run_all.py
```

**What this does:**
- Generates 64 placeholder flag images
- Uploads images to Pinata IPFS (if configured)
- Creates metadata JSON files with IPFS hashes
- Saves to `metadata/*.json`

**Note:** Backend does NOT need to be running for this step.

---

### Step 2: Reset Database & Seed from Metadata

```bash
cd ../backend
python reset_and_seed_from_metadata.py
```

**What this does:**
- Drops ALL existing database tables
- Creates fresh empty tables
- Reads `ai-generator/metadata/*.json` files
- Seeds database with:
  - Countries, Regions, Municipalities
  - Flags with proper IPFS hashes
  - All statuses set to 'available'

**Important:** Backend must be STOPPED for this step.

---

### Step 3: Deploy New Smart Contract (Optional)

If you want a completely fresh contract:

```bash
cd ../contracts
npx hardhat run scripts/deploy.js --network amoy
```

Then update the contract address in:
- `backend/.env` → `CONTRACT_ADDRESS=0x...`
- `frontend/.env` → `VITE_CONTRACT_ADDRESS=0x...`

---

### Step 4: Start Backend

```bash
cd ../backend
python main.py
```

Backend will now serve flags with proper IPFS hashes.

---

### Step 5: Start Frontend

```bash
cd ../frontend
npm run dev
```

Open http://localhost:5173 and test!

---

## Common Issues & Solutions

### ❌ "Device or resource busy" when deleting database
**Solution:** Stop the backend server first (Ctrl+C)

### ❌ Metadata files have empty IPFS hashes
**Solution:**
1. Add Pinata credentials to `.env`
2. Re-run `ai-generator/run_all.py`
3. Re-run `backend/reset_and_seed_from_metadata.py`

### ❌ "Cannot connect to backend" during AI generator
**Solution:** This is NORMAL. The AI generator tries to seed via API but fails when backend is stopped. That's why we have the separate `reset_and_seed_from_metadata.py` script.

### ❌ Database still shows old claimed flags
**Solution:** Make sure you:
1. Stopped the backend
2. Ran `reset_and_seed_from_metadata.py` (NOT the old `reset_database.py`)

---

## File Reference

### Scripts You Should Use:
- ✅ `ai-generator/run_all.py` - Generate images & IPFS
- ✅ `backend/reset_and_seed_from_metadata.py` - Reset DB & seed from metadata

### Scripts You Should NOT Use:
- ❌ `backend/reset_database.py` - OLD, incomplete (only creates empty tables)
- ❌ `backend/seed_data.py` - OLD, doesn't use IPFS hashes

---

## Verifying Success

After completing all steps, check:

1. **Database has fresh data:**
   ```bash
   cd backend
   python -c "from database import SessionLocal; from models import Flag; db = SessionLocal(); print(f'Flags: {db.query(Flag).count()}'); print(f'Available: {db.query(Flag).filter(Flag.first_nft_status == \"available\").count()}'); db.close()"
   ```

2. **Flags have IPFS hashes:**
   ```bash
   python -c "from database import SessionLocal; from models import Flag; db = SessionLocal(); flags_with_ipfs = db.query(Flag).filter(Flag.image_ipfs_hash.isnot(None)).count(); print(f'Flags with IPFS: {flags_with_ipfs}'); db.close()"
   ```

3. **Frontend displays images:** Open browser and check flag images load from IPFS

---

## Need Help?

If something doesn't work:
1. Check that backend is stopped when running database scripts
2. Verify Pinata credentials are correct
3. Check that metadata files exist in `ai-generator/metadata/`
4. Ensure you're using the NEW script (`reset_and_seed_from_metadata.py`)
