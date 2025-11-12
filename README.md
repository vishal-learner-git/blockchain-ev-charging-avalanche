# Avalanche EV Charging System 🚗⚡

A complete EV charging settlement system built on Avalanche with OCPP 1.6 protocol support.

## 📁 Clean Project Structure

```
avalanche-blr/
├── 📄 Core Configuration
│   ├── .env                    # Environment variables (private keys, RPC URLs)
│   ├── package.json           # Node.js dependencies
│   ├── hardhat.config.js      # Hardhat blockchain config
│   └── README.md              # This file
│
├── 📋 Smart Contracts
│   ├── contracts/
│   │   ├── Treasury.sol       # Payment and token management
│   │   └── SessionRegistry.sol # Charging session records
│   └── artifacts/             # Compiled contract artifacts
│
├── 🔧 Backend Server
│   └── backend/
│       ├── server.js          # OCPP server + API + WebSocket
│       └── package.json       # Backend dependencies
│
├── 🚗 Charger Simulator
│   └── simulator/
│       ├── simple_charger.js  # Virtual OCPP 1.6 charger
│       └── package.json       # Simulator dependencies
│
├── 🌐 Dashboard
│   └── dashboard.html         # Real-time web dashboard
│
├── 📜 Deployment Scripts
│   └── scripts/
│       ├── deploy-fuji.js     # Deploy to Avalanche Fuji testnet
│       ├── check-balance.js   # Check wallet balance
│       └── check-balance-simple.js # Simple balance checker
│
└── 🛠️ Utilities
    ├── live_monitor.sh        # Terminal dashboard
    └── test_integration.sh    # Integration test script
```

## 🚀 Quick Start

### 1. Start Backend Server
```bash
cd backend
node server.js
```

### 2. Start Charger Simulator
```bash
cd simulator
node simple_charger.js
```

### 3. Open Dashboard
```bash
# Open dashboard.html in your browser
firefox dashboard.html
```

### 4. Deploy to Avalanche Fuji
```bash
npx hardhat run scripts/deploy-fuji.js --network fuji
```

## 🎯 Core Features

- ✅ **OCPP 1.6 Protocol** - Real EV charger communication
- ✅ **Avalanche Integration** - Blockchain payments & settlements
- ✅ **Real-time Dashboard** - Live monitoring and control
- ✅ **WebSocket API** - Real-time updates
- ✅ **REST API** - Remote charger control
- ✅ **Smart Contracts** - Treasury and session management

## 📡 System Ports

- **8887** - OCPP WebSocket Server
- **8888** - Dashboard WebSocket
- **3001** - REST API Server

## 🔧 Environment Setup

1. **Add your private key** to `.env`
2. **Get test AVAX** from Fuji faucet
3. **Deploy contracts** to testnet
4. **Start all services**

## 🧪 Testing

```bash
# Test integration
./test_integration.sh

# Monitor system
./live_monitor.sh
```

Your complete EV charging system is ready! 🎉
