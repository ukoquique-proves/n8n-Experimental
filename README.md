# BASE- CRM Automation Project

This project implements the first step of the n8n CRM automation workflow based on the CRM-00 reference implementation.

## Project Overview

This is a self-contained n8n instance configured for CRM automation development. The system will be used to visually confirm the implementation and set up the foundation for the CRM workflow.

## Project Structure
```
BASE-/
├── .n8n/                          # n8n data directory (created automatically)
├── workflows/                     # n8n workflow files (to be created)
├── README.md                      # This file
├── CHANGELOG.md                   # Changelog documenting improvements and fixes
├── run_n8n.sh                    # n8n startup script
├── setup_environment.sh          # Environment setup script
└── n8n.log                       # n8n output log (created when running)
```

## Quick Start

1. **Setup Environment**:
   ```bash
   chmod +x setup_environment.sh && ./setup_environment.sh
   ```

2. **Start n8n**:
   ```bash
   chmod +x run_n8n.sh && ./run_n8n.sh
   ```

3. **Access n8n Interface**:
   - Open http://localhost:5678
   - Create your first workflow for visual confirmation

## Prerequisites

- **nvm (Node Version Manager)**: Required to manage Node.js versions
- **Node.js LTS**: Required to run n8n
- **npm**: Node Package Manager (included with Node.js)

## Initial Setup

1. First, ensure you have nvm installed. If not, install it using:
   ```bash
   curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
   ```
   Then restart your terminal or run:
   ```bash
   export NVM_DIR="$HOME/.nvm"
   [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
   ```

2. Run the setup script to install dependencies:
   ```bash
   chmod +x setup_environment.sh && ./setup_environment.sh
   ```

## Running n8n

To start the n8n service:

```bash
./run_n8n.sh
```

Once running, the n8n editor will be accessible at [http://localhost:5678](http://localhost:5678).

## Key Recommendations

* **Always use `run_n8n.sh`**: Start the service with this script to ensure the correct data directory and environment are used.

* **Do Not Delete `.n8n`**: This directory contains all your workflows, credentials, and user data.

* **Check Logs**: Monitor `n8n.log` for any issues or status updates.

## Project Status

The first step of running n8n for visual confirmation has been successfully implemented:
- n8n (v1.109.2) is installed and running on port 5678 with Node.js LTS (v22.19.0).
- Initial setup and configuration completed, including host settings to ensure UI connectivity.
- The n8n editor is accessible at [http://localhost:5678](http://localhost:5678) for workflow creation.
- All changes and fixes are documented in [CHANGELOG.md](CHANGELOG.md).

## Troubleshooting

If you encounter issues accessing the n8n interface:
- **Connection Errors**: Ensure n8n is running (`ps aux | grep n8n`) and the port 5678 is accessible (`curl -I http://localhost:5678`). Restart using `./run_n8n.sh` if needed.
- **UI Not Loading**: Refresh the browser, clear cache, or check for firewall settings blocking localhost connections.
- **Check Logs**: Review `n8n.log` for detailed error messages and startup status.

## n8n setup credentials

Enrique Corbellini
enrique.corbellini@gmail.com
placita2010

## Next Steps

After confirming n8n is running properly:
1. Create initial workflows in the n8n interface
2. Set up API credentials for ChatGPT and HighLevel
3. Import workflows from the CRM-00 reference project
4. Test the complete automation flow
