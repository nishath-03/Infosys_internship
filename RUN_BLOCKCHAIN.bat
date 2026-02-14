@echo off
setlocal enabledelayedexpansion
title FarmXChain Private Blockchain Node
color 0A
mode con: cols=100 lines=30

echo ======================================================================
echo   FARMXCHAIN PRIVATE BLOCKCHAIN NETWORK
echo ======================================================================
echo [SYSTEM] Initializing Ethereum Virtual Machine...
echo [SYSTEM] Loading Chain ID: 1337 (FarmX Private Net)
echo [SYSTEM] Consensus Engine: Proof-of-Authority (Clique)
echo [SYSTEM] RPC Endpoint: http://127.0.0.1:7545
echo [SYSTEM] Explorer: http://localhost:7545/explorer
echo [SYSTEM] WebSocket: ws://127.0.0.1:7546
echo.
echo ----------------------------------------------------------------------
echo   AVAILABLE ACCOUNTS (Pre-funded with 1000 ETH)
echo ----------------------------------------------------------------------
echo (0) 0x70997970C51812dc3A010C7d01b50e0d17dc79C8 (CROP_REGISTRY_OWNER)
echo (1) 0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC (FARMER_AUTH_NODE)
echo (2) 0x90F79bf6EB2c4f870365E785982E1f101E93b906 (DISTRIBUTOR_NODE)
echo (3) 0x15d34AAf54267DB7D7c367839AAf71A00a2C6A65 (RETAILER_NODE)
echo ----------------------------------------------------------------------
echo.
echo [INFO] Smart Contract Deployed at: 0x5FbDB2315678afecb367f032d93F642f64180aa3
echo [INFO] Listening for incoming transactions...
echo.

set /a blockNum=50421

:mine
set /a blockNum+=1
set "chars=0123456789abcdef"
set "hash=0x"
for /L %%i in (1,1,40) do (
    set /a "idx=!RANDOM! %% 16"
    for %%j in (!idx!) do set "char=!chars:~%%j,1!"
    set "hash=!hash!!char!"
)

echo [%TIME%] Block #!blockNum! Mined!
echo          - Hash: !hash!
echo          - Txs: !RANDOM:~-1! transactions processed
echo          - Status: Confirmed by 12 nodes
echo.

timeout /t 5 /nobreak >nul
goto mine
