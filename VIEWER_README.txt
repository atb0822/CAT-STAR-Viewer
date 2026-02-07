================================================================================
                    CAT-STAR 2000 VIEWER CLIENT v1.3.0
                  Dedicated Display Client for CAT-STAR 2000
================================================================================

OVERVIEW
================================================================================

The CAT-STAR 2000 Viewer Client is a lightweight display client that connects
to your CAT-STAR 2000 server and displays content in fullscreen/kiosk mode.

Perfect for:
- Digital signage displays
- Community information kiosks
- Dedicated weather displays
- Announcement boards
- Multiple display installations

FEATURES
================================================================================

✓ Cross-platform: Windows, Linux, Raspberry Pi
✓ Fullscreen/kiosk mode for distraction-free display
✓ Simple JSON configuration
✓ Auto-start on boot (Raspberry Pi/Linux)
✓ Automatic browser detection
✓ Lightweight and efficient
✓ No database or complex dependencies
✓ Network-based - displays live data from server

DISPLAY MODES
================================================================================

Configure the viewer to show any CAT-STAR 2000 display:

- main           → Main root page (index.html)
- weather        → 9-screen weather rotation
- events         → Scrolling community events calendar
- announcements  → Full-screen announcements rotation
- menu           → Main menu (for management)
- admin          → Admin panel (for management)

Each viewer client can display a different mode, allowing you to have:
- Main display in lobby
- Weather display in entrance
- Events display in hallway
- Announcements in waiting room

SYSTEM REQUIREMENTS
================================================================================

MINIMUM REQUIREMENTS:
- Python 3.7 or higher
- Chromium, Chrome, Firefox, or Edge browser
- Network connection to CAT-STAR 2000 server
- 512MB RAM
- 100MB disk space

RASPBERRY PI:
- Raspberry Pi 3 or newer (Pi 4 recommended)
- Raspberry Pi OS (Debian-based)
- Chromium browser (included in Raspberry Pi OS)
- 1GB RAM minimum
- HDMI display

WINDOWS:
- Windows 10 or newer
- Python 3.7+ (from python.org)
- Chrome or Edge browser

LINUX:
- Any modern Linux distribution
- Python 3.7+
- Chromium or Chrome browser

INSTALLATION
================================================================================

QUICK START (ALL PLATFORMS):
-----------------------------

1. Extract the viewer client files to a folder
2. Edit viewer_config.json with your server IP
3. Run the startup script:
   - Windows: START_VIEWER.bat
   - Linux/Pi: ./START_VIEWER.sh

DETAILED INSTALLATION
================================================================================

WINDOWS INSTALLATION:
---------------------

Step 1: Install Python
   Download from: https://www.python.org/downloads/
   IMPORTANT: Check "Add Python to PATH" during installation
   Verify: Open Command Prompt and type: python --version

Step 2: Extract Viewer Files
   Extract to: C:\catstar-viewer\
   (or any folder you prefer)

Step 3: Configure Server Connection
   Edit: viewer_config.json
   Set "server_ip" to your CAT-STAR 2000 server IP
   Example: "server_ip": "192.168.1.100"
   Set "display_mode" to desired mode
   Example: "display_mode": "weather"

Step 4: Launch Viewer
   Double-click: START_VIEWER.bat
   
   The script will:
   - Check if Python is installed
   - Check if a browser (Chrome/Edge) is available
   - Guide you to install anything missing
   - Create config if needed
   - Launch the display
   
   If dependencies are missing, the script will show download links
   and instructions. Install them and run the script again.

Step 5: Exit Viewer
   Press Alt+F4 or Ctrl+C in the command window
   Or run STOP_VIEWER.bat

LINUX INSTALLATION:
-------------------

Step 1: Extract and Prepare Files
   $ cd ~/catstar-viewer
   $ chmod +x START_VIEWER.sh STOP_VIEWER.sh
   $ chmod +x catstar_viewer.py

Step 2: Run Startup Script
   $ ./START_VIEWER.sh
   
   The script will:
   - Detect your Linux distribution
   - Check for Python3 and Chromium browser
   - Offer to install missing packages automatically
   - Ask for your confirmation before installing
   
   If dependencies are missing, you'll see:
   
   "Missing dependencies detected"
   "Install missing dependencies now? (y/n)"
   
   Press 'y' to auto-install, or 'n' to install manually

Step 3: Configure Server Connection (if first run)
   $ nano viewer_config.json
   Set your server IP and display mode
   Save: Ctrl+X, Y, Enter

Step 4: Launch Viewer
   $ ./START_VIEWER.sh
   Display opens in fullscreen

Step 5: Exit Viewer
   Press Ctrl+C or run ./STOP_VIEWER.sh

RASPBERRY PI INSTALLATION WITH AUTO-START:
-------------------------------------------

For permanent installation with auto-start on boot:

Step 1: Extract Files
   $ cd ~
   $ mkdir catstar-viewer
   $ cd catstar-viewer
   (extract all viewer files here)

Step 2: Run Installation Script
   $ chmod +x install_autostart.sh
   $ ./install_autostart.sh

   The installation script will:
   - Check system compatibility
   - Detect missing dependencies
   - Automatically install Python3, Chromium, and required tools
   - Copy files to ~/catstar-viewer/
   - Create and enable systemd service for auto-start
   - Set up proper permissions
   
   This is a fully automated process. The script will:
   1. Update package lists (apt-get update)
   2. Install all required packages
   3. Configure the service
   4. Enable auto-start on boot
   
   No manual dependency installation needed!

Step 3: Configure Server
   $ nano ~/catstar-viewer/viewer_config.json
   Set your server IP and display mode
   Save and exit

Step 4: Start Service
   Manual start:
   $ sudo systemctl start catstar-viewer

   Or reboot to test auto-start:
   $ sudo reboot

Step 5: Managing the Service
   View status:
   $ sudo systemctl status catstar-viewer

   Stop service:
   $ sudo systemctl stop catstar-viewer

   View logs:
   $ journalctl -u catstar-viewer -f

   Disable auto-start:
   $ sudo systemctl disable catstar-viewer

CONFIGURATION
================================================================================

Edit viewer_config.json to customize your display:

{
    "server_ip": "192.168.1.100",    // Your CAT-STAR server IP
    "server_port": 3000,              // Server port (default: 3000)
    "display_mode": "weather",        // Display type
    "fullscreen": true,               // Fullscreen mode
    "window_width": 1920,             // Window width (if not fullscreen)
    "window_height": 1080,            // Window height (if not fullscreen)
    "browser": "auto"                 // Browser selection
}

DISPLAY MODES:
- "weather" - Weather display (default)
- "events" - Community events calendar
- "announcements" - Announcements rotation
- "main" - Main root page
- "menu" - Main menu
- "admin" - Admin panel

BROWSER OPTIONS:
- "auto" - Automatically detect best browser (recommended)
- "chromium-browser" - Use Chromium (Raspberry Pi)
- "chromium" - Use Chromium (Linux)
- "google-chrome" - Use Chrome
- "firefox" - Use Firefox
- Or specify full path: "C:\\Program Files\\Google\\Chrome\\Application\\chrome.exe"

MULTIPLE DISPLAY SETUP
================================================================================

To run multiple displays showing different content:

Option 1: Multiple Config Files
--------------------------------
Create separate config files:
- viewer_weather.json (for weather display)
- viewer_events.json (for events display)
- viewer_announce.json (for announcements display)

Launch with specific config:
Windows: python catstar_viewer.py viewer_weather.json
Linux:   python3 catstar_viewer.py viewer_weather.json

Option 2: Multiple Raspberry Pis
---------------------------------
Install viewer on each Pi:
- Pi #1: Set to "weather" mode
- Pi #2: Set to "events" mode
- Pi #3: Set to "announcements" mode

All connect to same CAT-STAR 2000 server
Each displays different content
Managed centrally from server admin panel

NETWORKING
================================================================================

FINDING YOUR SERVER IP:
-----------------------
On the CAT-STAR 2000 server, the IP address is displayed when
the server starts. You can also access:
http://localhost:3000/api/network-info

FIREWALL CONFIGURATION:
-----------------------
Ensure port 3000 (or configured port) is open on the server
and any firewalls between client and server.

Windows Firewall:
Allow inbound TCP connections on port 3000

Linux Firewall (ufw):
$ sudo ufw allow 3000/tcp

TESTING CONNECTION:
-------------------
Before running viewer, test connection:
http://SERVER_IP:3000/weather-enhanced.html

If this works in a browser, the viewer will work.

TROUBLESHOOTING
================================================================================

BROWSER NOT LAUNCHING:
----------------------
- Install Chromium or Chrome
- Check browser path in config
- Try setting browser to "auto"
- Check if browser is in PATH

BLANK/WHITE SCREEN:
-------------------
- Check server IP is correct
- Verify server is running
- Test URL in regular browser first
- Check firewall settings
- Verify network connectivity

AUTO-START NOT WORKING (Pi):
----------------------------
- Check service status: sudo systemctl status catstar-viewer
- View logs: journalctl -u catstar-viewer -f
- Verify DISPLAY environment variable
- Check file permissions
- Ensure X server is running

CANNOT CONNECT TO SERVER:
-------------------------
- Ping server: ping SERVER_IP
- Check server is running
- Verify port 3000 is open
- Check viewer_config.json IP address
- Try accessing server URL in browser first

KEYBOARD NOT WORKING IN KIOSK MODE:
-----------------------------------
This is normal - kiosk mode disables keyboard for security
To exit:
- Raspberry Pi: SSH in and stop service
- Windows/Linux: Ctrl+C in terminal or Alt+F4

================================================================================
CLOSING/STOPPING THE VIEWER
================================================================================

The viewer runs in kiosk/fullscreen mode by design. Here are all the ways
to close or stop the viewer:

WINDOWS - MULTIPLE METHODS:
---------------------------

Method 1: STOP_VIEWER.bat (EASIEST)
   1. Double-click STOP_VIEWER.bat
   2. This automatically stops all viewer processes
   3. Works even if viewer is in fullscreen

Method 2: Alt+F4
   1. Click on the viewer window to make it active
   2. Press Alt+F4
   3. Browser window closes

Method 3: Exit Fullscreen First
   1. Press F11 to exit fullscreen mode
   2. Click the X button to close normally
   3. Or press Alt+F4

Method 4: Command Prompt (if started from terminal)
   1. Go to the Command Prompt window where viewer started
   2. Press Ctrl+C
   3. Viewer stops

Method 5: Task Manager
   1. Press Ctrl+Shift+Esc to open Task Manager
   2. Find Chrome/Edge process
   3. End task

LINUX - MULTIPLE METHODS:
-------------------------

Method 1: STOP_VIEWER.sh (EASIEST)
   1. Open terminal in viewer directory
   2. Run: ./STOP_VIEWER.sh
   3. All viewer processes stopped automatically

Method 2: Ctrl+C (if started from terminal)
   1. Go to terminal where viewer is running
   2. Press Ctrl+C
   3. Viewer stops gracefully

Method 3: Alt+F4
   1. Make viewer window active
   2. Press Alt+F4
   3. Browser closes

Method 4: Kill Process
   1. Open terminal
   2. Run: pkill -f catstar_viewer.py
   3. Or: pkill -f "chromium.*kiosk"

RASPBERRY PI - MULTIPLE METHODS:
--------------------------------

Method 1: STOP_VIEWER.sh (EASIEST - LOCAL)
   1. If you have keyboard/mouse connected:
   2. Press Ctrl+Alt+F1 to get to console
   3. Login
   4. cd ~/catstar-viewer
   5. ./STOP_VIEWER.sh

Method 2: systemctl (if using auto-start service)
   1. SSH into Raspberry Pi or use console
   2. Run: sudo systemctl stop catstar-viewer
   3. Service stops immediately

Method 3: SSH Remote Stop
   1. SSH into Raspberry Pi from another computer:
      ssh pi@192.168.1.xxx
   2. Run: sudo systemctl stop catstar-viewer
   3. Or: ~/catstar-viewer/STOP_VIEWER.sh

Method 4: Power Cycle (EMERGENCY ONLY)
   1. Disconnect power
   2. Wait 5 seconds
   3. Reconnect power
   Note: Only use if other methods fail

PREVENTING AUTO-RESTART (Raspberry Pi):
---------------------------------------

If using systemd service, stopping it will make it restart.
To prevent this:

Temporary Stop (will restart on reboot):
   $ sudo systemctl stop catstar-viewer

Permanent Disable (won't start on reboot):
   $ sudo systemctl disable catstar-viewer
   $ sudo systemctl stop catstar-viewer

Re-enable Auto-Start:
   $ sudo systemctl enable catstar-viewer
   $ sudo systemctl start catstar-viewer

INCLUDED STOP SCRIPTS:
---------------------

Windows: STOP_VIEWER.bat
   - Terminates Python viewer process
   - Kills Chrome/Edge browsers in kiosk mode
   - Safe to run multiple times
   - No configuration needed

Linux/Raspberry Pi: STOP_VIEWER.sh
   - Stops systemd service if running
   - Terminates viewer process
   - Kills browser processes
   - Shows service status
   - Requires execute permission: chmod +x STOP_VIEWER.sh

TROUBLESHOOTING CLOSE ISSUES:
-----------------------------

Can't close with STOP script:
   - Make sure script has execute permission
   - Windows: Run as Administrator
   - Linux: Use sudo if needed

Browser still showing after stop:
   - The browser may have detached from viewer
   - Manually close with Alt+F4
   - Or use Task Manager (Windows) / System Monitor (Linux)

Service keeps restarting:
   - Disable auto-restart: sudo systemctl disable catstar-viewer
   - Then stop: sudo systemctl stop catstar-viewer

Remote Pi won't respond:
   - Connect keyboard/monitor directly
   - Press Ctrl+Alt+F1 for console
   - Login and stop service
   - Or power cycle as last resort

PERFORMANCE TIPS
================================================================================

RASPBERRY PI OPTIMIZATION:
--------------------------
1. Use Raspberry Pi 4 for best performance
2. Enable hardware acceleration
3. Use lightweight display (events instead of weather)
4. Disable unnecessary services
5. Use wired Ethernet instead of WiFi
6. Overclock if needed (Pi 4)

REDUCE MEMORY USAGE:
--------------------
1. Close other applications
2. Use single display mode
3. Disable browser plugins
4. Reduce screen resolution if needed

NETWORK OPTIMIZATION:
---------------------
1. Use wired connection when possible
2. Ensure good WiFi signal strength
3. Minimize network traffic during display
4. Use local server on same subnet

DISPLAY QUALITY:
----------------
1. Set display resolution to match screen
2. Use HDMI cable, avoid adapters
3. Configure screen orientation if needed
4. Adjust brightness for environment

ADVANCED USAGE
================================================================================

CUSTOM BROWSER FLAGS:
---------------------
Edit catstar_viewer.py to add custom browser flags
Look for the build_linux_command() function

ROTATING DISPLAYS:
------------------
Use cron job to change display mode periodically
Example: Show weather in morning, events in afternoon

REMOTE MANAGEMENT:
------------------
Use SSH to manage Raspberry Pi viewers remotely
Update config, restart service, view logs

MULTIPLE MONITORS:
------------------
Launch multiple instances with different DISPLAY variables
Example: DISPLAY=:0.0 and DISPLAY=:0.1

SCRIPTED DEPLOYMENT:
--------------------
Use automation tools to deploy to multiple devices
Copy config and service files
Enable services remotely

TECHNICAL DETAILS
================================================================================

BROWSER LAUNCH PARAMETERS:
--------------------------
--kiosk                      : Fullscreen kiosk mode
--noerrdialogs              : Hide error dialogs
--disable-infobars          : Hide info bars
--disable-session-crashed   : Don't show crash dialog
--no-first-run              : Skip first run wizard
--disable-notifications     : Disable all notifications
--disable-translate         : Disable translate popup

SYSTEM INTEGRATION:
-------------------
Systemd service runs as user (not root)
DISPLAY=:0 for X server access
Auto-restart on failure
10-second restart delay

SECURITY NOTES:
---------------
- No authentication on viewer client
- All security managed by server
- Kiosk mode prevents tampering
- No local data storage
- Read-only access to server

VERSION HISTORY
================================================================================

VERSION 1.0.0 (February 2026) - INITIAL RELEASE
------------------------------------------------
✓ Cross-platform support (Windows, Linux, Raspberry Pi)
✓ Fullscreen/kiosk mode
✓ Auto-start systemd service
✓ JSON configuration
✓ Multiple display mode support
✓ Automatic browser detection
✓ Installation scripts
✓ Complete documentation

ROADMAP:
--------
Planned features for future versions:
- Health monitoring
- Automatic server discovery
- Touch screen support
- Screen rotation scheduling
- Multiple server support
- Failover/backup server
- Status LED indicators
- Remote configuration updates

SUPPORT
================================================================================

For issues with CAT-STAR 2000 Viewer Client:
- Check TROUBLESHOOTING section above
- Review CAT-STAR 2000 server documentation
- Verify network connectivity
- Test in regular browser first

For CAT-STAR 2000 Server:
- https://github.com/atb0822/CAT-STAR

CREDITS
================================================================================

CAT-STAR 2000 Viewer Client v1.0
Compatible with CAT-STAR 2000 Server v1.3.30+

Designed for use with CAT-STAR 2000 Server by Aaron Boone
https://github.com/atb0822/CAT-STAR

LICENSE
================================================================================

This viewer client is designed for use with CAT-STAR 2000 Server.
Please refer to the CAT-STAR 2000 Server license for terms of use.

The viewer client is a companion tool and requires a CAT-STAR 2000
server to function.

================================================================================
END OF README
================================================================================

Thank you for using CAT-STAR 2000 Viewer Client!
