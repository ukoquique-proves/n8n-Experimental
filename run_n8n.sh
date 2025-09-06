#!/bin/bash

# Unset PREFIX to avoid conflicts with nvm
unset PREFIX

# Set NVM_DIR to the correct location
export NVM_DIR="$HOME/.config/nvm"

PORT=5678

# Source nvm if it exists
if [ -s "$NVM_DIR/nvm.sh" ]; then
    . "$NVM_DIR/nvm.sh"
    . "$NVM_DIR/bash_completion"
else
    echo "Error: nvm not found in $NVM_DIR"
    exit 1
fi

# Use Node.js LTS
nvm use --lts

# Find and kill the process using the port
PID=$(lsof -ti :$PORT 2>/dev/null)
if [ -n "$PID" ]; then
  echo "Process $PID is using port $PORT. Terminating it."
  kill -9 "$PID" 2>/dev/null || true
  sleep 2 # Give the OS a moment to release the port
fi

echo "Starting n8n..."
# Get the absolute path of the script's directory
SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

# Set n8n user folder to the local .n8n directory
export N8N_USER_FOLDER="$SCRIPT_DIR/.n8n"
echo "Using n8n data folder: $N8N_USER_FOLDER"

# Start n8n with full path and environment variables to ensure stability
export N8N_HOST="0.0.0.0"
export WEBHOOK_URL="http://localhost:5678"
export DB_SQLITE_POOL_SIZE=10
export N8N_RUNNERS_ENABLED=true
export N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS=true
nohup $NVM_BIN/n8n start --no-sandbox > n8n.log 2>&1 &
echo "n8n started in background. Check n8n.log for output."
