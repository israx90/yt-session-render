#!/bin/bash
echo "Starting Xvfb virtual display..."
Xvfb :99 -screen 0 1280x720x24 -nolisten tcp > /tmp/xvfb.log 2>&1 &
sleep 2
export DISPLAY=:99

# Print running processes to help debugging
ps aux

echo "Starting yt-session-generator on port ${PORT:-8080}..."
exec python server_entrypoint.py --port "${PORT:-8080}" --bind-address "0.0.0.0"
