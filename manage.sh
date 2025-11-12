#!/bin/bash

# EV Charging System Management Script
echo "⚡ EV ChargePay System Manager"
echo "=============================="
echo ""

# Function to check if a port is in use
check_port() {
    if lsof -Pi :$1 -sTCP:LISTEN -t >/dev/null ; then
        return 0  # Port is in use
    else
        return 1  # Port is free
    fi
}

# Function to start backend
start_backend() {
    echo "🔧 Starting Backend Server (port 3001)..."
    cd /home/venkat/avalanche-blr/backend
    node server.js &
    BACKEND_PID=$!
    echo "Backend PID: $BACKEND_PID"
    sleep 2
}

# Function to start charger simulator  
start_simulator() {
    echo "🔌 Starting Charger Simulator..."
    cd /home/venkat/avalanche-blr/simulator
    node simple_charger.js &
    SIMULATOR_PID=$!
    echo "Simulator PID: $SIMULATOR_PID"
    sleep 2
}

# Function to start old dashboard
start_old_dashboard() {
    echo "📊 Old Dashboard available at: http://localhost:3001"
    echo "   (Served by backend server)"
}

# Function to start new dashboard
start_new_dashboard() {
    echo "🚀 Starting New Dashboard v2 (port 3002)..."
    cd /home/venkat/avalanche-blr/dashboard-v2
    if [ ! -d "node_modules" ]; then
        echo "📦 Installing dependencies..."
        npm install
    fi
    ./node_modules/.bin/next dev -p 3002 &
    DASHBOARD_PID=$!
    echo "Dashboard v2 PID: $DASHBOARD_PID"
    sleep 3
}

# Check current status
echo "📋 Current Status:"
if check_port 3001; then
    echo "   ✅ Backend (port 3001): Running"
else
    echo "   ❌ Backend (port 3001): Not running"
fi

if check_port 3002; then
    echo "   ✅ Dashboard v2 (port 3002): Running"
else
    echo "   ❌ Dashboard v2 (port 3002): Not running"
fi

echo ""
echo "🎯 Choose an option:"
echo "1) Start Full System (Backend + Simulator + New Dashboard)"
echo "2) Start Backend Only"
echo "3) Start New Dashboard Only"
echo "4) Stop All Services"
echo "5) Show Service URLs"
echo "6) Exit"
echo ""

read -p "Enter your choice (1-6): " choice

case $choice in
    1)
        echo ""
        echo "🚀 Starting Full EV Charging System..."
        start_backend
        start_simulator
        start_new_dashboard
        echo ""
        echo "✅ System Started Successfully!"
        echo "🌐 Access URLs:"
        echo "   📊 New Dashboard: http://localhost:3002"
        echo "   ⚙️  Admin Panel: http://localhost:3002/admin"  
        echo "   📱 Old Dashboard: http://localhost:3001"
        echo "   🔗 Backend API: http://localhost:3001/api/status"
        echo ""
        echo "Press Ctrl+C to stop all services"
        wait
        ;;
    2)
        start_backend
        start_simulator
        echo "✅ Backend services started"
        echo "📱 Dashboard: http://localhost:3001"
        wait
        ;;
    3)
        start_new_dashboard
        echo "✅ New Dashboard started"
        echo "🌐 Dashboard v2: http://localhost:3002"
        echo "⚙️  Admin Panel: http://localhost:3002/admin"
        wait
        ;;
    4)
        echo "🛑 Stopping all services..."
        pkill -f "node.*server.js"
        pkill -f "node.*simple_charger.js"
        pkill -f "next"
        echo "✅ All services stopped"
        ;;
    5)
        echo "🌐 Service URLs:"
        echo "   📊 New Dashboard: http://localhost:3002"
        echo "   ⚙️  Admin Panel: http://localhost:3002/admin"
        echo "   📱 Old Dashboard: http://localhost:3001"
        echo "   🔗 Backend API: http://localhost:3001/api/status"
        echo "   📡 WebSocket: ws://localhost:8888"
        ;;
    6)
        echo "👋 Goodbye!"
        exit 0
        ;;
    *)
        echo "❌ Invalid choice"
        exit 1
        ;;
esac
