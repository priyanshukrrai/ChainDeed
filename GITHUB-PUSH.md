# Push LandChain to GitHub

This folder is already a Git repository with an initial commit on the `main`
branch. You just need to create an empty GitHub repo and push.

## Step 1 — Create an empty repo on GitHub

1. Go to https://github.com/new
2. Name it e.g. `landchain-web3`.
3. **Do NOT** add a README, .gitignore, or license (this repo already has them).
4. Click **Create repository**. Copy the repo URL GitHub shows you.

## Step 2 — Push from your computer

Open a terminal in this folder and run (replace the URL with yours):

```bash
git remote add origin https://github.com/YOUR_USERNAME/landchain-web3.git
git push -u origin main
```

That's it — refresh your GitHub repo page and the files will be there.

### If you cloned this fresh (no commits yet)

If for some reason git history is missing, run this first:

```bash
git init
git add -A
git commit -m "Initial commit: LandChain Web3 land registry"
git branch -M main
```

then do Step 2.

## Authentication note

When you push, GitHub asks you to sign in. Use a **Personal Access Token** as the
password (Settings → Developer settings → Personal access tokens), or use the
**GitHub CLI** (`gh auth login`) / GitHub Desktop if you prefer a UI.

## Next: one-click deploy to Vercel

Once it's on GitHub, go to https://vercel.com/new, import the repo, leave the
build settings empty (Framework: Other), and click Deploy. See `VERCEL-DEPLOY.md`.
