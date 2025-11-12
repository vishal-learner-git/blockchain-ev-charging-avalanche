#!/bin/bash

echo "🚀 Starting EV Charging Demo for Judges"
echo "========================================"

# Kill any existing processes first
echo "🧹 Cleaning up any existing processes..."
pkill -f "node.*server.js" 2>/dev/null || true
pkill -f "node.*simple_charger.js" 2>/dev/null || true  
pkill -f "next dev" 2>/dev/null || true
sleep 2

# Create logs directory if it doesn't exist
mkdir -p logs

echo ""
echo "📡 Starting Backend Server..."
cd backend
nohup node server.js > ../logs/backend.log 2>&1 &
echo "✅ Backend starting on ports 8887, 8888, 3001"

# Wait for backend to fully start
sleep 4

echo ""
echo "🔌 Starting Charger Simulator..."
cd ../simulator  
nohup node simple_charger.js > ../logs/simulator.log 2>&1 &
echo "✅ Charger simulator connecting..."

# Wait for charger to connect
sleep 3

echo ""
echo "💻 Starting Dashboard..."
cd ../dashboard-v2
nohup node ./node_modules/next/dist/bin/next dev -p 3002 > ../logs/dashboard.log 2>&1 &
echo "✅ Dashboard starting on port 3002"

# Wait for dashboard to compile
echo "⏳ Waiting for dashboard to compile..."
sleep 10

echo ""
echo "🎉 DEMO READY!"
echo "=============="
echo "🌐 Dashboard URL: http://localhost:3002"
echo "📊 Backend API: http://localhost:3001/api/status"
echo ""
echo "📋 JUDGE DEMO STEPS:"
echo "1. Open http://localhost:3002 in browser"
echo "2. Connect MetaMask wallet" 
echo "3. Top up with 0.1 AVAX"
echo "4. Start charging session (real blockchain tx)"
echo "5. Watch live kWh updates"
echo "6. Stop session (automatic settlement)"
echo ""
echo "📜 Logs: tail -f logs/dashboard.log"
echo "🛑 To stop: ./stop-demo.sh"
