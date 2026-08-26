#!/bin/bash

# Clean up any leftover lock files from previous runs
rm -f /tmp/.X99-lock

echo "Starting Xvfb virtual display..."
Xvfb :99 -screen 0 1280x720x24 -nolisten tcp &
sleep 2

export DISPLAY=:99

# Check if Xvfb is running
ps aux | grep Xvfb

echo "Starting yt-session-generator on port ${PORT:-8080}..."
exec python server_entrypoint.py --port "${PORT:-8080}" --bind-address "0.0.0.0"
