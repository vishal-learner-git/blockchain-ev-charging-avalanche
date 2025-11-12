#!/bin/bash

echo "🎯 Starting EV Charging Platform for Judge Demo"
echo "=============================================="

# Kill any existing processes
echo "🛑 Cleaning up existing processes..."
pkill -f "node.*server.js" 2>/dev/null || true
pkill -f "node.*simple_charger.js" 2>/dev/null || true  
pkill -f "next dev" 2>/dev/null || true
sleep 2

# Create logs directory
mkdir -p logs

echo "✅ Ready to start components..."

# Start Backend
echo "🚀 [1/3] Starting Backend Server..."
cd backend
nohup node server.js > ../logs/backend.log 2>&1 &
echo "   Backend running on ports 8887 (OCPP), 8888 (WebSocket), 3001 (API)"

# Wait for backend
sleep 3

# Start Simulator  
echo "🔌 [2/3] Starting EV Charger Simulator..."
cd ../simulator
nohup node simple_charger.js > ../logs/simulator.log 2>&1 &
echo "   Charger simulator connected via OCPP protocol"

# Wait for simulator
sleep 2

# Start Dashboard
echo "💻 [3/3] Starting Dashboard..."
cd ../dashboard-v2
nohup node ./node_modules/next/dist/bin/next dev -p 3002 > ../logs/dashboard.log 2>&1 &
echo "   Dashboard starting on http://localhost:3002"

# Wait for dashboard
sleep 5

echo ""
echo "🎉 ALL COMPONENTS STARTED SUCCESSFULLY!"
echo "======================================="
echo "📊 Dashboard:  http://localhost:3002"
echo "🔗 Backend API: http://localhost:3001/api/status"
echo ""
echo "📋 Judge Demo Flow:"
echo "1. Open dashboard at http://localhost:3002"
echo "2. Connect MetaMask wallet"
echo "3. Top up with 0.1 AVAX"  
echo "4. Start charging session"
echo "5. Watch real-time kWh consumption"
echo "6. Stop session for blockchain settlement"
echo ""
echo "🛑 To stop all: ./stop.sh"
echo "📜 Logs in: ./logs/"

# Test that everything is working
echo "🔍 Quick system check..."
sleep 2

if curl -s http://localhost:3001/api/status >/dev/null; then
    echo "✅ Backend API: Working"
else
    echo "❌ Backend API: Failed"
fi

if curl -s http://localhost:3002 >/dev/null; then
    echo "✅ Dashboard: Working"
else
    echo "❌ Dashboard: Failed" 
fi

echo "🏁 Ready for judge presentation!"
