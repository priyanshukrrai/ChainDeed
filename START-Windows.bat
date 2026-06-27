@echo off
title LandChain Preview
echo ===============================================
echo   LandChain - Web3 Land Registry (Sepolia)
echo ===============================================
echo.
echo Starting a local preview server...
echo Your browser will open at http://localhost:5500
echo.
echo Keep this window open while previewing.
echo Close it (or press Ctrl+C) to stop.
echo.
start "" http://localhost:5500
python -m http.server 5500 || py -m http.server 5500
pause
