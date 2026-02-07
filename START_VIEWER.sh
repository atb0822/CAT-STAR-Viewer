#!/bin/bash
# CAT-STAR 2000 Viewer Client - Linux/Raspberry Pi Launcher
# This script checks dependencies and launches the viewer client

echo "==============================================="
echo "CAT-STAR 2000 VIEWER CLIENT - LINUX"
echo "==============================================="
echo ""
echo "Checking dependencies..."
echo ""

# Detect OS and package manager
if [ -f /etc/debian_version ]; then
    PKG_MANAGER="apt-get"
    OS_TYPE="debian"
elif [ -f /etc/redhat-release ]; then
    PKG_MANAGER="dnf"
    OS_TYPE="redhat"
elif [ -f /etc/arch-release ]; then
    PKG_MANAGER="pacman"
    OS_TYPE="arch"
else
    PKG_MANAGER="unknown"
    OS_TYPE="unknown"
fi

NEED_INSTALL=0
PACKAGES_TO_INSTALL=""

# ============================================
# CHECK PYTHON 3
# ============================================
if ! command -v python3 &> /dev/null; then
    echo "[X] Python 3 is NOT installed"
    NEED_INSTALL=1
    if [ "$OS_TYPE" = "debian" ]; then
        PACKAGES_TO_INSTALL="$PACKAGES_TO_INSTALL python3"
    elif [ "$OS_TYPE" = "redhat" ]; then
        PACKAGES_TO_INSTALL="$PACKAGES_TO_INSTALL python3"
    elif [ "$OS_TYPE" = "arch" ]; then
        PACKAGES_TO_INSTALL="$PACKAGES_TO_INSTALL python"
    fi
else
    echo "[OK] Python 3 detected: $(python3 --version)"
fi

# ============================================
# CHECK BROWSER
# ============================================
BROWSER_FOUND=0

if command -v chromium-browser &> /dev/null; then
    echo "[OK] Chromium browser detected"
    BROWSER_FOUND=1
elif command -v chromium &> /dev/null; then
    echo "[OK] Chromium detected"
    BROWSER_FOUND=1
elif command -v google-chrome &> /dev/null; then
    echo "[OK] Google Chrome detected"
    BROWSER_FOUND=1
elif command -v firefox &> /dev/null; then
    echo "[OK] Firefox detected"
    BROWSER_FOUND=1
else
    echo "[X] No suitable browser found"
    NEED_INSTALL=1
    if [ "$OS_TYPE" = "debian" ]; then
        PACKAGES_TO_INSTALL="$PACKAGES_TO_INSTALL chromium-browser"
    elif [ "$OS_TYPE" = "redhat" ]; then
        PACKAGES_TO_INSTALL="$PACKAGES_TO_INSTALL chromium"
    elif [ "$OS_TYPE" = "arch" ]; then
        PACKAGES_TO_INSTALL="$PACKAGES_TO_INSTALL chromium"
    fi
fi

# ============================================
# INSTALL MISSING DEPENDENCIES
# ============================================
if [ $NEED_INSTALL -eq 1 ]; then
    echo ""
    echo "==============================================="
    echo "MISSING DEPENDENCIES DETECTED"
    echo "==============================================="
    echo ""
    echo "The following packages need to be installed:"
    echo "$PACKAGES_TO_INSTALL"
    echo ""
    
    if [ "$PKG_MANAGER" = "unknown" ]; then
        echo "Unable to detect package manager for automatic installation."
        echo "Please manually install: $PACKAGES_TO_INSTALL"
        echo ""
        exit 1
    fi
    
    echo "Install command will be:"
    if [ "$OS_TYPE" = "debian" ]; then
        echo "  sudo apt-get update"
        echo "  sudo apt-get install -y $PACKAGES_TO_INSTALL"
    elif [ "$OS_TYPE" = "redhat" ]; then
        echo "  sudo dnf install -y $PACKAGES_TO_INSTALL"
    elif [ "$OS_TYPE" = "arch" ]; then
        echo "  sudo pacman -S --noconfirm $PACKAGES_TO_INSTALL"
    fi
    echo ""
    
    read -p "Install missing dependencies now? (y/n) " -n 1 -r
    echo ""
    
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo ""
        echo "Installing dependencies..."
        echo ""
        
        if [ "$OS_TYPE" = "debian" ]; then
            sudo apt-get update
            sudo apt-get install -y $PACKAGES_TO_INSTALL
        elif [ "$OS_TYPE" = "redhat" ]; then
            sudo dnf install -y $PACKAGES_TO_INSTALL
        elif [ "$OS_TYPE" = "arch" ]; then
            sudo pacman -S --noconfirm $PACKAGES_TO_INSTALL
        fi
        
        if [ $? -eq 0 ]; then
            echo ""
            echo "==============================================="
            echo "Dependencies installed successfully!"
            echo "==============================================="
            echo ""
        else
            echo ""
            echo "ERROR: Failed to install dependencies"
            echo "Please install manually and try again"
            echo ""
            exit 1
        fi
    else
        echo ""
        echo "Installation cancelled."
        echo "Please install dependencies manually and run this script again."
        echo ""
        exit 0
    fi
else
    echo ""
    echo "==============================================="
    echo "All dependencies OK!"
    echo "==============================================="
    echo ""
fi

# ============================================
# MAKE SCRIPTS EXECUTABLE
# ============================================
chmod +x catstar_viewer.py 2>/dev/null
chmod +x STOP_VIEWER.sh 2>/dev/null

# ============================================
# CHECK CONFIG FILE
# ============================================
if [ ! -f "viewer_config.json" ]; then
    echo "Creating default configuration..."
    python3 catstar_viewer.py
    echo ""
    echo "Configuration created: viewer_config.json"
    echo "Please edit the configuration file with your server IP address"
    echo ""
    echo "Edit with: nano viewer_config.json"
    echo "After editing, run this script again to start the viewer"
    exit 0
fi

# ============================================
# LAUNCH VIEWER
# ============================================
echo "Starting CAT-STAR 2000 Viewer..."
echo ""
python3 catstar_viewer.py

exit_code=$?

if [ $exit_code -ne 0 ]; then
    echo ""
    echo "Viewer stopped with error (code: $exit_code)"
    echo ""
    read -p "Press Enter to exit..."
fi

exit $exit_code
