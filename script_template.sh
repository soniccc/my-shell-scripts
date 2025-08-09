#!/bin/zsh
#
# Script Name: <script_name>.sh
# Description: <short description of what this script does>
# Author: Your Name
# Created: <YYYY-MM-DD>
# Version: 1.0
#
# Usage:
#   <script_name>.sh [options]
#
# Notes:
#   - Designed for macOS with zsh
#   - Place this script in ~/.local/bin and make it executable
#

########################################
# Safety settings
########################################
set -euo pipefail
IFS=$'\n\t'

########################################
# Logging helpers
########################################
log_info()    { echo "ℹ️  [INFO] $*"; }
log_success() { echo "✅ [SUCCESS] $*"; }
log_warn()    { echo "⚠️  [WARNING] $*"; }
log_error()   { echo "❌ [ERROR] $*" >&2; }

########################################
# Main script logic
########################################
main() {
    log_info "Starting <script_name>..."

    # === Your code here ===
    echo "Hello from <script_name>!"

    log_success "<script_name> completed."
}

########################################
# Run main
########################################
main "$@"
