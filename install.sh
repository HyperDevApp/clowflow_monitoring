#!/bin/bash
# ClowFlow Monitoring - Install & Setup
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
VENV_DIR="$SCRIPT_DIR/.venv"
PLIST_NAME="com.clowflow.monitoring"
PLIST_PATH="$HOME/Library/LaunchAgents/$PLIST_NAME.plist"
LOG_DIR="$HOME/.clowflow_monitoring/logs"

echo "=== ClowFlow Monitoring Setup ==="

# Create virtual environment
if [ ! -d "$VENV_DIR" ]; then
    echo "Creating virtual environment..."
    python3 -m venv "$VENV_DIR"
fi

echo "Installing dependencies..."
"$VENV_DIR/bin/pip" install -q -r "$SCRIPT_DIR/requirements.txt"

# Create log directory
mkdir -p "$LOG_DIR"

# Take initial snapshot
echo "Taking initial snapshot..."
"$VENV_DIR/bin/python" "$SCRIPT_DIR/monitor.py" --snapshot

echo ""
echo "Setup complete!"
echo ""
echo "Usage:"
echo "  # Run monitoring in foreground"
echo "  $VENV_DIR/bin/python $SCRIPT_DIR/monitor.py"
echo ""
echo "  # Take a snapshot"
echo "  $VENV_DIR/bin/python $SCRIPT_DIR/monitor.py --snapshot"
echo ""
echo "  # Show changes since last snapshot"
echo "  $VENV_DIR/bin/python $SCRIPT_DIR/monitor.py --diff"
echo ""
echo "  # Install as background service (macOS)"
echo "  bash $SCRIPT_DIR/install.sh --service"
echo ""

# Optional: install as launchd service
if [ "$1" = "--service" ]; then
    echo "Installing as macOS LaunchAgent..."

    cat > "$PLIST_PATH" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>$PLIST_NAME</string>
    <key>ProgramArguments</key>
    <array>
        <string>$VENV_DIR/bin/python</string>
        <string>$SCRIPT_DIR/monitor.py</string>
        <string>-c</string>
        <string>$SCRIPT_DIR/config.json</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
    <key>StandardOutPath</key>
    <string>$LOG_DIR/monitor.stdout.log</string>
    <key>StandardErrorPath</key>
    <string>$LOG_DIR/monitor.stderr.log</string>
    <key>WorkingDirectory</key>
    <string>$SCRIPT_DIR</string>
</dict>
</plist>
PLIST

    launchctl unload "$PLIST_PATH" 2>/dev/null || true
    launchctl load "$PLIST_PATH"
    echo "Service installed and running!"
    echo "  Stop:    launchctl unload $PLIST_PATH"
    echo "  Start:   launchctl load $PLIST_PATH"
    echo "  Logs:    tail -f $LOG_DIR/monitor.stdout.log"
fi
