#!/usr/bin/env bash
set -euo pipefail

# calls all individual setup scripts for macos
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
"$SCRIPT_DIR/install-dev.sh"
"$SCRIPT_DIR/git-scripts.sh"
"$SCRIPT_DIR/git-defaults.sh"
"$SCRIPT_DIR/git-functions.sh"
"$SCRIPT_DIR/apps.sh"
"$SCRIPT_DIR/vscode.sh"
"$SCRIPT_DIR/raycast.sh"
"$SCRIPT_DIR/terminal.sh"
"$SCRIPT_DIR/dock-cleanup.sh" --defer-restart
"$SCRIPT_DIR/system-tweaks.sh"
