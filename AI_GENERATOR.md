# AI Image Generator - Quick Guide

## What It Does

Generates flag images using AI from text prompts:
- **Replicate API** (Stable Diffusion XL) - requires paid account
- **Stability AI** - has free tier (25 credits)
- **Placeholder** - free fallback (no AI, basic graphics)

## Setup

```bash
cd ai-generator
pip install -r requirements.txt
```

## Get API Keys (Optional)

### Replicate (Best Quality)
1. Sign up: https://replicate.com/account
2. Add payment method
3. Get API token: `r8_xxx...`

### Stability AI (Free Tier Available)
1. Sign up: https://platform.stability.ai/
2. Get API key: `sk-xxx...`
3. Free: 25 credits (~25 images)

## Configure

Add to root `.env` file:
```bash
# AI Image Generation
REPLICATE_API_TOKEN=r8_xxx...
STABILITY_API_KEY=sk-xxx...
```

## Generate Images

### With AI (Requires API Key)
```bash
cd ai-generator
python generate_flags.py
```

### Placeholder Mode (FREE, No API)
```bash
python generate_flags.py --placeholder
```
Creates simple heraldic-style flags using Python PIL.

### Test API Connection
```bash
python generate_flags.py --test
```

### Generate Metadata Only
```bash
python generate_flags.py --metadata-only
```

## Output

Images saved to: `ai-generator/output/`
Metadata saved to: `ai-generator/metadata/`

## Usage Examples

```bash
# Generate all flags with AI
python generate_flags.py

# Generate placeholders (free)
python generate_flags.py --placeholder

# Test Replicate API
python generate_flags.py --test

# See all options
python generate_flags.py --help
```

## How It Works

1. **Prompt Generation**: Creates text description of flag
   - Example: "heraldic emblem of Town Hall in Barcelona, coat of arms style, bold colors"

2. **AI Generation**: Sends prompt to AI service
   - Replicate (best quality, paid)
   - Stability AI (good quality, free tier)
   - Placeholder (basic graphics, always free)

3. **Saves Image**: PNG file (1024x1024)

4. **Creates Metadata**: JSON with attributes

## Cost

- **Replicate**: ~$0.01-0.05 per image
- **Stability AI**: Free 25 credits, then ~$0.01 per image
- **Placeholder**: FREE

## Rate Limits

Script waits 10 seconds between API calls to avoid rate limits.

Generating 64 flags (8 municipalities × 8 types):
- With AI: ~15-20 minutes
- Placeholder: ~1 minute

## Troubleshooting

**"Insufficient credits"**
- Add payment to Replicate account
- Or use `--placeholder` mode

**"Rate limited"**
- Script auto-waits
- Just be patient

**No API keys configured**
- Script auto-switches to placeholder mode
- Or add keys to `.env`

Done!
