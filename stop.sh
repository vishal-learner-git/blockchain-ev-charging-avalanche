#!/bin/bash

echo "🛑 Stopping EV Charging Platform"
echo "================================"

# Kill all project processes
pkill -f "node.*server.js" 2>/dev/null && echo "✅ Backend stopped"
pkill -f "node.*simple_charger.js" 2>/dev/null && echo "✅ Simulator stopped"  
pkill -f "next dev" 2>/dev/null && echo "✅ Dashboard stopped"

# Clean up any remaining processes on our ports
lsof -ti:8887 | xargs kill -9 2>/dev/null || true
lsof -ti:8888 | xargs kill -9 2>/dev/null || true
lsof -ti:3001 | xargs kill -9 2>/dev/null || true
lsof -ti:3002 | xargs kill -9 2>/dev/null || true

echo "🏁 All components stopped successfully"
