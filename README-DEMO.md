# 🚗⚡ EV Charging Platform on Avalanche

**Blockchain-powered EV charging with real OCPP protocol integration**

## 🚀 Quick Start (For Judge Demo)

### 1. Start the Platform
```bash
./start.sh
```

### 2. Open Dashboard  
Navigate to: **http://localhost:3002**

### 3. Demo Flow
1. **Connect MetaMask** (top-right button)
2. **Top up balance** (+0.1 AVAX button)  
3. **Start charging** (requires MetaMask approval)
4. **Watch live kWh** consumption
5. **Stop session** for blockchain settlement

### 4. Stop the Platform
```bash
./stop.sh
```

## 🎯 Technical Highlights

- **Real Blockchain**: Avalanche Fuji testnet
- **Industry Protocol**: OCPP 1.6 for EV chargers
- **Live Updates**: WebSocket real-time data
- **Smart Contracts**: Treasury + Session management
- **Modern UI**: Next.js with professional design

## 📊 Architecture

- **Backend**: Node.js OCPP server (ports 8887, 8888, 3001)
- **Simulator**: Virtual EV charger with OCPP protocol  
- **Dashboard**: Next.js app with blockchain integration (port 3002)
- **Blockchain**: Smart contracts on Avalanche Fuji

## 🔗 Smart Contracts

- **Treasury**: `0x9Aa0b861F4897f665eE69e5E7CA01bEBa9e5c0C7`
- **Session Registry**: `0x3c8e52bbC4e92f8D1A3b5E21E8c8C8b7F5e4D3a2`
- **Network**: Avalanche Fuji Testnet

---
**Ready for judge presentation! 🎪**
