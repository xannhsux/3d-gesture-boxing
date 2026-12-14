#!/bin/bash

# 3D gesture punching game launcher

echo "🎮 Starting the 3D gesture punching game..."
echo ""

# Check whether Python is installed
if command -v python3 &> /dev/null; then
    echo "✅ Starting a local server with Python..."
    echo "📱 Open this URL in your browser: http://localhost:8000"
    echo "⚠️  Press Ctrl+C to stop the server"
    echo ""
    python3 -m http.server 8000
elif command -v python &> /dev/null; then
    echo "✅ Starting a local server with Python..."
    echo "📱 Open this URL in your browser: http://localhost:8000"
    echo "⚠️  Press Ctrl+C to stop the server"
    echo ""
    python -m http.server 8000
else
    echo "❌ Python was not found. Use another launch method."
    echo ""
    echo "Option 1: Install Python, then run this script"
    echo "Option 2: Run with Node.js: npx http-server"
    echo "Option 3: Open index.html directly in a browser (may not work correctly)"
fi

