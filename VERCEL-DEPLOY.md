# Deploying LandChain to Vercel

Vercel hosts your **frontend website** (a static site). Your **smart contract**
still lives on the Ethereum **Sepolia** testnet — deploy it once via Remix, then
point the website at it.

---

## Step 0 — Deploy the contract first (one time)

1. Deploy `contracts/LandRegistry.sol` on https://remix.ethereum.org
   (Injected Provider – MetaMask, on Sepolia).
2. Copy the deployed **contract address** (0x…).

## Step 1 — Hardcode the address (recommended for public sites)

So every visitor uses the same registry without pasting anything:

1. Open `index.html`.
2. Find this line near the top of the `<script>`:
   ```js
   const HARDCODED_CONTRACT = ""; // e.g. "0xAbC123..."
   ```
3. Put your address in the quotes:
   ```js
   const HARDCODED_CONTRACT = "0xYourDeployedAddressHere";
   ```
4. Save.

> Skip this if you'd rather each visitor enters the address in the About tab.

---

## Step 2 — Deploy to Vercel

There is **no build step** — it's plain HTML/JS. Pick either method.

### Method A — Vercel CLI (fastest, no GitHub needed)

```bash
npm install -g vercel      # one-time install
cd landchain-web3          # the folder with index.html
vercel                     # answer the prompts (accept defaults)
vercel --prod              # publish to your live URL
```

- When asked “In which directory is your code located?” press Enter (“./”).
- When asked about build settings, accept the defaults (no build command,
  output directory = current).
- Vercel prints your live `https://<project>.vercel.app` URL.

### Method B — GitHub + Vercel dashboard

1. Push this folder to a GitHub repo.
2. Go to https://vercel.com/new and **Import** the repo.
3. Framework Preset: **Other**. Build Command: *(leave empty)*.
   Output Directory: *(leave empty / `./`)*.
4. Click **Deploy**. Done — you get a live URL that auto-redeploys on every push.

---

## Step 3 — Use it

1. Open your `https://…vercel.app` URL.
2. Click **Connect MetaMask** (must be on Sepolia).
3. If you didn't hardcode the address, open **About** and paste it once.
4. Register / list / buy / transfer — every action is a real Sepolia transaction
   with an Etherscan link, and the **Activity** tab shows who bought and sold.

## Notes

- MetaMask requires HTTPS — Vercel provides it automatically. ✅
- Only these files are needed for the website: `index.html`, `abi.json`,
  `vercel.json` (and `contracts/` is harmless to include). The `START-*` scripts
  are only for local preview and can be ignored by Vercel.
- This is a **Sepolia testnet demo** — no real funds or legal property records.
