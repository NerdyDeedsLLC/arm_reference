#!/bin/bash

# Start local web server and open in browser
# Serves ARM instruction reference documentation at http://localhost:8080

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PORT=8080
URL="http://localhost:${PORT}"

echo "🚀 Starting ARM reference documentation server..."
echo "📂 Directory: $PROJECT_DIR"
echo "🌐 URL: $URL"
echo ""
echo "Press Ctrl+C to stop the server"
echo ""

# Open browser in background
(
    sleep 2  # Give server time to start
    echo "🌍 Opening browser..."
    if command -v open &> /dev/null; then
        # macOS
        open "$URL"
    elif command -v xdg-open &> /dev/null; then
        # Linux
        xdg-open "$URL"
    elif command -v start &> /dev/null; then
        # Windows (Git Bash)
        start "$URL"
    else
        echo "⚠️  Could not open browser automatically. Visit $URL manually."
    fi
) &

# Start server in foreground
cd "$PROJECT_DIR"
python3 -m http.server $PORT
