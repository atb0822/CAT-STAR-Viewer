#!/usr/bin/env python3
"""
CAT-STAR 2000 Viewer Client
Cross-platform display client for CAT-STAR 2000 server
Compatible with Windows, Linux, and Raspberry Pi
"""

import json
import os
import sys
import subprocess
import platform
import time
import signal
from pathlib import Path

class CATStarViewer:
    def __init__(self, config_file='viewer_config.json'):
        self.config_file = config_file
        self.config = self.load_config()
        self.browser_process = None
        self.system = platform.system()
        
    def load_config(self):
        """Load configuration from JSON file"""
        if not os.path.exists(self.config_file):
            print(f"Config file not found: {self.config_file}")
            print("Creating default configuration...")
            self.create_default_config()
        
        with open(self.config_file, 'r') as f:
            return json.load(f)
    
    def create_default_config(self):
        """Create default configuration file"""
        default_config = {
            "server_ip": "192.168.1.100",
            "server_port": 3000,
            "display_mode": "weather",
            "fullscreen": True,
            "auto_reconnect": True,
            "reconnect_delay": 10,
            "window_width": 1920,
            "window_height": 1080,
            "browser": "auto"
        }
        
        with open(self.config_file, 'w') as f:
            json.dump(default_config, f, indent=4)
        
        print(f"Created default config: {self.config_file}")
        print("Please edit the configuration and run again.")
        return default_config
    
    def get_display_url(self):
        """Build the URL based on display mode"""
        server_ip = self.config['server_ip']
        port = self.config['server_port']
        mode = self.config['display_mode']
        
        # Map display modes to URLs
        mode_urls = {
            'main': '/',
            'weather': '/weather-enhanced.html',
            'events': '/events-display.html',
            'announcements': '/announcements-display.html',
            'menu': '/menu.html',
            'admin': '/admin.html'
        }
        
        path = mode_urls.get(mode, '/weather-enhanced.html')
        url = f"http://{server_ip}:{port}{path}"
        
        return url
    
    def find_browser(self):
        """Find suitable browser for the platform"""
        browser_pref = self.config.get('browser', 'auto')
        
        if browser_pref != 'auto':
            return browser_pref
        
        # Platform-specific browser detection
        if self.system == 'Linux':
            # Check for common browsers on Linux/Raspberry Pi
            browsers = [
                'chromium-browser',  # Raspberry Pi default
                'chromium',
                'google-chrome',
                'firefox'
            ]
            for browser in browsers:
                if self.command_exists(browser):
                    return browser
        
        elif self.system == 'Windows':
            # Windows browsers
            chrome_paths = [
                r'C:\Program Files\Google\Chrome\Application\chrome.exe',
                r'C:\Program Files (x86)\Google\Chrome\Application\chrome.exe',
                r'C:\Program Files\Microsoft\Edge\Application\msedge.exe',
            ]
            for path in chrome_paths:
                if os.path.exists(path):
                    return path
        
        elif self.system == 'Darwin':  # macOS
            return 'open'
        
        return None
    
    def command_exists(self, command):
        """Check if a command exists in PATH"""
        try:
            subprocess.run([command, '--version'], 
                         stdout=subprocess.DEVNULL, 
                         stderr=subprocess.DEVNULL)
            return True
        except FileNotFoundError:
            return False
    
    def launch_browser(self):
        """Launch browser in kiosk/fullscreen mode"""
        url = self.get_display_url()
        browser = self.find_browser()
        
        if not browser:
            print("ERROR: No suitable browser found!")
            print("Please install Chromium or Chrome")
            sys.exit(1)
        
        print(f"Launching {browser}")
        print(f"Display URL: {url}")
        print(f"Mode: {self.config['display_mode']}")
        
        # Build command based on browser and platform
        if self.system == 'Linux':
            cmd = self.build_linux_command(browser, url)
        elif self.system == 'Windows':
            cmd = self.build_windows_command(browser, url)
        elif self.system == 'Darwin':
            cmd = self.build_macos_command(browser, url)
        else:
            print(f"Unsupported platform: {self.system}")
            sys.exit(1)
        
        # Launch browser
        try:
            self.browser_process = subprocess.Popen(cmd)
            print("\n" + "="*60)
            print("CAT-STAR 2000 VIEWER CLIENT RUNNING")
            print("="*60)
            print(f"Server: {self.config['server_ip']}:{self.config['server_port']}")
            print(f"Display: {self.config['display_mode'].upper()}")
            print("\nPress Ctrl+C to exit")
            print("="*60 + "\n")
            
        except Exception as e:
            print(f"Failed to launch browser: {e}")
            sys.exit(1)
    
    def build_linux_command(self, browser, url):
        """Build command for Linux browsers"""
        cmd = [browser]
        
        if self.config['fullscreen']:
            # Kiosk mode flags
            cmd.extend([
                '--kiosk',
                '--noerrdialogs',
                '--disable-infobars',
                '--disable-session-crashed-bubble',
                '--disable-translate',
            ])
        else:
            cmd.extend([
                f"--window-size={self.config['window_width']},{self.config['window_height']}",
            ])
        
        # Common flags
        cmd.extend([
            '--no-first-run',
            '--disable-notifications',
            '--disable-features=Translate',
            url
        ])
        
        return cmd
    
    def build_windows_command(self, browser, url):
        """Build command for Windows browsers"""
        cmd = [browser]
        
        if self.config['fullscreen']:
            cmd.extend([
                '--kiosk',
                '--disable-infobars',
            ])
        else:
            cmd.extend([
                f"--window-size={self.config['window_width']},{self.config['window_height']}",
            ])
        
        cmd.extend([
            '--no-first-run',
            '--disable-notifications',
            url
        ])
        
        return cmd
    
    def build_macos_command(self, browser, url):
        """Build command for macOS"""
        # macOS using 'open' command
        return ['open', '-a', 'Google Chrome', '--args', '--kiosk', url]
    
    def wait_for_exit(self):
        """Wait for browser to exit or Ctrl+C"""
        try:
            self.browser_process.wait()
        except KeyboardInterrupt:
            print("\n\nShutting down viewer...")
            self.cleanup()
    
    def cleanup(self):
        """Clean up browser process"""
        if self.browser_process:
            try:
                if self.system == 'Windows':
                    self.browser_process.terminate()
                else:
                    self.browser_process.send_signal(signal.SIGTERM)
                
                # Wait a moment for graceful shutdown
                time.sleep(1)
                
                if self.browser_process.poll() is None:
                    self.browser_process.kill()
                
            except Exception as e:
                print(f"Error during cleanup: {e}")
    
    def run(self):
        """Main run method"""
        print("\n" + "="*60)
        print("CAT-STAR 2000 VIEWER CLIENT")
        print("="*60)
        print(f"Version: 1.3.0")
        print(f"Platform: {self.system}")
        print(f"Config: {self.config_file}")
        print("="*60 + "\n")
        
        self.launch_browser()
        self.wait_for_exit()
        
        print("Viewer stopped.")


def main():
    """Main entry point"""
    # Check for config file argument
    config_file = 'viewer_config.json'
    if len(sys.argv) > 1:
        config_file = sys.argv[1]
    
    viewer = CATStarViewer(config_file)
    viewer.run()


if __name__ == '__main__':
    main()
