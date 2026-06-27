#!/bin/bash
# LandChain - Web3 Land Registry preview launcher (macOS / Linux)
cd "$(dirname "$0")"
echo "=============================================="
echo "  LandChain - Web3 Land Registry (Sepolia)"
echo "=============================================="
echo ""
echo "Starting a local preview server at http://localhost:5500"
echo "Keep this window open while previewing. Press Ctrl+C to stop."
echo ""
# open the browser after a short delay (mac uses 'open', linux uses 'xdg-open')
( sleep 1; (open http://localhost:5500 2>/dev/null || xdg-open http://localhost:5500 2>/dev/null) ) &
python3 -m http.server 5500
