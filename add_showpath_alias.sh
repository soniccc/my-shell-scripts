#!/bin/zsh
#
# Script Name: add_showpath_alias.sh
# Description: <short description of what this script does>
# Author: B Chahal
# Created: 2025-08-09
# Version: 1.0
#
# Usage:
#   add_showpath_alias.sh [options]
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
    log_info "Adding 'showpath' alias to ~/.zshrc..."

# The alias prints PATH one entry per line, numbered.
local alias_cmd="alias showpath='echo \"\$PATH\" | tr \":\" \"\\n\" | nl'"

# Add alias if it doesn't already exist (exact line match)
if grep -Fxq "$alias_cmd" ~/.zshrc; then
    log_warn "Alias 'showpath' already exists in ~/.zshrc"
else
    echo "$alias_cmd" >> ~/.zshrc
    log_success "Alias 'showpath' added to ~/.zshrc"
fi

# Reload zsh config so the alias is available immediately
log_info "Reloading ~/.zshrc..."
source ~/.zshrc
log_success "Reloaded. Try: showpath"
}

########################################
# Run main
########################################
main "$@"
