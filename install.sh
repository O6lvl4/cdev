#!/bin/bash

# ============================================================================
# cdev Installer Script
# One-line installation for the cdev CLI tool
# ============================================================================

set -euo pipefail

readonly CDEV_REPO="https://raw.githubusercontent.com/yourusername/cdev/main/cdev"
readonly CDEV_HOME="${HOME}/.cdev"
readonly CDEV_BIN="${CDEV_HOME}/bin"

# Colors
readonly GREEN='\033[0;32m'
readonly BLUE='\033[0;34m'
readonly YELLOW='\033[1;33m'
readonly RED='\033[0;31m'
readonly NC='\033[0m'

log() { echo -e "${BLUE}[installer]${NC} $*"; }
success() { echo -e "${GREEN}[✓]${NC} $*"; }
error() { echo -e "${RED}[✗]${NC} $*" >&2; }
warn() { echo -e "${YELLOW}[!]${NC} $*"; }

install_cdev() {
    log "Installing cdev CLI tool..."
    
    # Create directories
    mkdir -p "${CDEV_BIN}"
    
    # Download main script
    log "Downloading cdev..."
    if command -v curl >/dev/null 2>&1; then
        curl -sSL "${CDEV_REPO}" -o "${CDEV_BIN}/cdev"
    elif command -v wget >/dev/null 2>&1; then
        wget -qO "${CDEV_BIN}/cdev" "${CDEV_REPO}"
    else
        error "Neither curl nor wget found. Please install one of them."
        exit 1
    fi
    
    # Make executable
    chmod +x "${CDEV_BIN}/cdev"
    
    # Run the self-installer
    "${CDEV_BIN}/cdev" install
    
    success "cdev installed successfully!"
    echo ""
    echo -e "${YELLOW}Quick Start:${NC}"
    echo "  1. Restart terminal or run: source ~/.bashrc"
    echo "  2. Test: cdev --version"
    echo "  3. Build: cdev build 'Go REST API with PostgreSQL' ./my-api"
}

# Check if running as install script
if [[ "${1:-}" == "install" ]] || [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    install_cdev
fi