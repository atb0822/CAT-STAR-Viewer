#!/bin/bash
# CAT-STAR 2000 Viewer - Installation Script for Raspberry Pi
# This script sets up the viewer to auto-start on boot

echo "=========================================="
echo "CAT-STAR 2000 VIEWER - RASPBERRY PI SETUP"
echo "=========================================="
echo ""

# ============================================
# SYSTEM CHECK
# ============================================
# Check if running on Raspberry Pi
if [ ! -f /proc/device-tree/model ]; then
    echo "WARNING: This doesn't appear to be a Raspberry Pi"
    echo "This script is designed for Raspberry Pi but may work on other Linux systems"
    echo ""
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 0
    fi
fi

# Check if running as regular user (not root)
if [ "$EUID" -eq 0 ]; then 
    echo "ERROR: Do not run this script as root!"
    echo "Run as regular user (pi): ./install_autostart.sh"
    exit 1
fi

INSTALL_DIR="$HOME/catstar-viewer"
CURRENT_DIR=$(pwd)
USER=$(whoami)

echo "Installation directory: $INSTALL_DIR"
echo "Current user: $USER"
echo ""

# ============================================
# CHECK AND INSTALL DEPENDENCIES
# ============================================
echo "Checking dependencies..."
echo ""

NEED_INSTALL=0
PACKAGES_TO_INSTALL=""

# Check Python 3
if ! command -v python3 &> /dev/null; then
    echo "[X] Python 3 is NOT installed"
    PACKAGES_TO_INSTALL="$PACKAGES_TO_INSTALL python3"
    NEED_INSTALL=1
else
    echo "[OK] Python 3 detected: $(python3 --version)"
fi

# Check Chromium
if ! command -v chromium-browser &> /dev/null && ! command -v chromium &> /dev/null; then
    echo "[X] Chromium browser is NOT installed"
    PACKAGES_TO_INSTALL="$PACKAGES_TO_INSTALL chromium-browser"
    NEED_INSTALL=1
else
    echo "[OK] Chromium browser detected"
fi

# Check X11 utilities
if ! command -v xrandr &> /dev/null; then
    echo "[X] X11 utilities not found"
    PACKAGES_TO_INSTALL="$PACKAGES_TO_INSTALL x11-xserver-utils"
    NEED_INSTALL=1
else
    echo "[OK] X11 utilities detected"
fi

# Install missing packages
if [ $NEED_INSTALL -eq 1 ]; then
    echo ""
    echo "Installing required packages..."
    echo "Packages: $PACKAGES_TO_INSTALL"
    echo ""
    
    sudo apt-get update
    if [ $? -ne 0 ]; then
        echo "ERROR: Failed to update package list"
        exit 1
    fi
    
    sudo apt-get install -y $PACKAGES_TO_INSTALL
    if [ $? -ne 0 ]; then
        echo "ERROR: Failed to install packages"
        exit 1
    fi
    
    echo ""
    echo "Dependencies installed successfully!"
else
    echo ""
    echo "All dependencies already installed!"
fi

echo ""

# ============================================
# CREATE INSTALLATION DIRECTORY
# ============================================
# Create installation directory if it doesn't exist
if [ ! -d "$INSTALL_DIR" ]; then
    echo "Creating installation directory..."
    mkdir -p "$INSTALL_DIR"
fi

# ============================================
# COPY FILES
# ============================================
# Copy files to installation directory
echo "Copying viewer files..."
cp catstar_viewer.py "$INSTALL_DIR/"
cp viewer_config.json "$INSTALL_DIR/" 2>/dev/null || python3 catstar_viewer.py
cp START_VIEWER.sh "$INSTALL_DIR/"
cp STOP_VIEWER.sh "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/catstar_viewer.py"
chmod +x "$INSTALL_DIR/START_VIEWER.sh"
chmod +x "$INSTALL_DIR/STOP_VIEWER.sh"

# ============================================
# CREATE SYSTEMD SERVICE
# ============================================
echo ""
echo "Creating systemd service..."
SERVICE_FILE="/tmp/catstar-viewer.service"

cat > "$SERVICE_FILE" << EOF
[Unit]
Description=CAT-STAR 2000 Viewer Client
After=network-online.target graphical.target
Wants=network-online.target

[Service]
Type=simple
User=$USER
WorkingDirectory=$INSTALL_DIR
Environment="DISPLAY=:0"
Environment="XAUTHORITY=$HOME/.Xauthority"
ExecStart=/usr/bin/python3 $INSTALL_DIR/catstar_viewer.py
Restart=always
RestartSec=10

[Install]
WantedBy=graphical.target
EOF

# Install and enable service
sudo mv "$SERVICE_FILE" /etc/systemd/system/catstar-viewer.service
sudo systemctl daemon-reload
sudo systemctl enable catstar-viewer.service

if [ $? -eq 0 ]; then
    echo "Service installed and enabled successfully!"
else
    echo "ERROR: Failed to install service"
    exit 1
fi

# ============================================
# COMPLETION MESSAGE
# ============================================
echo ""
echo "=========================================="
echo "INSTALLATION COMPLETE!"
echo "=========================================="
echo ""
echo "Important: Edit your configuration file:"
echo "  nano $INSTALL_DIR/viewer_config.json"
echo ""
echo "Set your CAT-STAR 2000 server IP address and display mode"
echo ""
echo "Service commands:"
echo "  Start now:     sudo systemctl start catstar-viewer"
echo "  Stop:          sudo systemctl stop catstar-viewer"
echo "  View status:   sudo systemctl status catstar-viewer"
echo "  View logs:     journalctl -u catstar-viewer -f"
echo "  Disable:       sudo systemctl disable catstar-viewer"
echo ""
echo "The viewer will automatically start on boot"
echo ""
echo "To test manually before enabling auto-start:"
echo "  cd $INSTALL_DIR"
echo "  ./START_VIEWER.sh"
echo ""
echo "=========================================="
