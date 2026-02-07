#!/bin/bash
# CAT-STAR 2000 Viewer Client - Linux/Raspberry Pi Stop Script
# This script stops the running viewer client

echo "==============================================="
echo "CAT-STAR 2000 VIEWER - STOP VIEWER"
echo "==============================================="
echo ""

echo "Stopping CAT-STAR 2000 Viewer..."
echo ""

# Method 1: Stop systemd service (if installed)
if systemctl is-active --quiet catstar-viewer 2>/dev/null; then
    echo "Stopping systemd service..."
    sudo systemctl stop catstar-viewer
    echo "Service stopped!"
    echo ""
fi

# Method 2: Kill Python viewer processes
if pgrep -f "catstar_viewer.py" > /dev/null; then
    echo "Stopping viewer process..."
    pkill -f "catstar_viewer.py"
    echo "Process stopped!"
    echo ""
fi

# Method 3: Kill browser processes (launched by viewer)
# Kill Chromium in kiosk mode
if pgrep -f "chromium.*kiosk" > /dev/null; then
    echo "Closing browser windows..."
    pkill -f "chromium.*kiosk"
    echo "Browser closed!"
    echo ""
fi

# Kill Chrome in kiosk mode
if pgrep -f "chrome.*kiosk" > /dev/null; then
    echo "Closing browser windows..."
    pkill -f "chrome.*kiosk"
    echo "Browser closed!"
    echo ""
fi

echo "==============================================="
echo "Viewer stopped!"
echo "==============================================="
echo ""
echo "If display is still showing, you can also:"
echo "- Press Ctrl+C in the terminal"
echo "- Press Alt+F4 to close browser window"
echo "- Press F11 to exit fullscreen"
echo ""

# If systemd service exists, show status
if systemctl list-unit-files | grep -q catstar-viewer.service 2>/dev/null; then
    echo "Service status:"
    sudo systemctl status catstar-viewer --no-pager | head -n 5
fi

exit 0
