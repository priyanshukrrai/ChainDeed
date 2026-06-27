# ChainDeed — Web3 Land Registry (MetaMask + Ethereum Sepolia)

A real decentralized land-registry dApp. You register, list, **pay for** and
transfer property **on the Ethereum Sepolia testnet**, signing every action from
your **MetaMask** wallet. Each action is a real on-chain transaction with a hash
you can open on Sepolia Etherscan. The Registry tab shows the live on-chain
registry information for every property.

## What you need

1. **MetaMask** browser extension — https://metamask.io/download/
2. Switch MetaMask to the **Sepolia test network** (the app offers a one-click switch).
3. Free **test ETH** from a faucet (for gas):
   - https://sepoliafaucet.com
   - https://faucet.quicknode.com/ethereum/sepolia
   - https://www.alchemy.com/faucets/ethereum-sepolia

## Step 1 — Deploy the smart contract (5 min, no install)

The easiest path is **Remix** (browser IDE, nothing to install):

1. Open https://remix.ethereum.org
2. Create a file `LandRegistry.sol` and paste in `contracts/LandRegistry.sol`.
3. **Solidity Compiler** tab → select version **0.8.20** (or newer) → *Compile*.
4. **Deploy & Run** tab → Environment = **Injected Provider – MetaMask**
   (make sure MetaMask is on Sepolia) → click **Deploy** → confirm in MetaMask.
5. Copy the **deployed contract address** (under “Deployed Contracts”).

> Prefer Hardhat/Foundry? Deploy `contracts/LandRegistry.sol` to Sepolia the
> usual way; the ABI is in `abi.json`.

## Step 2 — Run the dApp

Because browsers block `fetch()` on `file://`, serve the folder over HTTP:

```bash
cd landchain-web3
python3 -m http.server 5500
```

Open **http://localhost:5500**. (The ABI is also embedded in the page, so even a
direct file open works — but a local server is recommended.)

1. Click **Connect MetaMask** (top right) and approve.
2. If prompted, **Switch to Sepolia**.
3. Go to the **About** tab and paste your **deployed contract address**, then Save.
4. Done — register a property, list it for sale, and buy/transfer it.

## What you can do

| Action | What happens on-chain |
|---|---|
| **Register** a property | `registerProperty(...)` writes the record; you become the holder |
| **List for sale** | `listForSale(id, priceWei)` sets an ETH price |
| **Buy** (pay) | `buyProperty(id, name)` — you **pay ETH from your wallet**; funds go to the seller and ownership transfers to you |
| **Transfer** (gift) | `transferOwnership(id, to, name)` moves ownership with no payment |
| **Registry info** | `getAllProperties()` reads every record (id, plot, owner, location, area, valuation, holder wallet, sale price, registered date) |

Every write pops a MetaMask confirmation and returns a **transaction hash** with
a one-click **Etherscan** link.

## Files

| File | Purpose |
|---|---|
| `contracts/LandRegistry.sol` | The Solidity smart contract (deploy this) |
| `index.html` | The dApp UI (ethers.js v6 + MetaMask) |
| `abi.json` | Contract ABI (also embedded in `index.html`) |
| `README.md` | This guide |

## How ownership & payments work

- Each property stores a `holder` address — the wallet that currently owns it.
- Selling lists a `priceWei`; a buyer calls `buyProperty` sending exactly that
  much ETH. The contract forwards the ETH to the seller and flips ownership in
  the same transaction — atomic, trustless.
- Because every block references the previous one, the registry history is
  tamper-evident and publicly auditable on Etherscan.

## Notes

- This targets **Sepolia test ETH only** — it has no real monetary value.
- Valuation (₹) is stored as on-chain metadata; the sale price is in ETH/wei.
- Gas fees are paid in Sepolia test ETH, so keep a small balance from a faucet.
