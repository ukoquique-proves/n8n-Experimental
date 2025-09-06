#!/bin/bash

# Unset PREFIX to avoid conflicts with nvm
unset PREFIX

# Set NVM_DIR to the correct location
export NVM_DIR="$HOME/.config/nvm"

# Source nvm if it exists
if [ -s "$NVM_DIR/nvm.sh" ]; then
    . "$NVM_DIR/nvm.sh"
    . "$NVM_DIR/bash_completion"
else
    echo "nvm not found in $NVM_DIR. Please install nvm first."
    exit 1
fi

# Install Node.js LTS version
echo "Installing Node.js LTS..."
nvm install --lts
nvm use --lts

# Install n8n globally
echo "Installing n8n globally..."
npm install -g n8n

echo "Setup complete! You can now run n8n using ./run_n8n.sh"
