#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/util/dock-functions.sh"

export PATH="$PATH:/opt/homebrew/bin:/usr/local/bin"
if ! command -v gum >/dev/null; then
  echo "Gum is required. Run setup/macos/install-dev.sh first." >&2
  exit 1
fi

apps=(
  '/System/Applications/Utilities/Terminal.app'
  '/System/Applications/Utilities/Activity Monitor.app'
  '/Applications/Spotify.app'
  '/Applications/Slack.app'
  '/Applications/Visual Studio Code.app'
  '/Applications/Obsidian.app'
  '/Applications/Google Chrome.app'
  '/Applications/Firefox.app'
  '/System/Applications/System Settings.app'
  '/Applications/ChatGPT.app'
  '/Applications/Discord.app'
)

if [[ ! -t 0 ]] || ! gum confirm --default=false "Replace pinned Dock apps and remove all pinned folders?"; then
  echo "Kept the current Dock layout."
  exit 0
fi

clear_dock
disable_recent_apps_from_dock
for app in "${apps[@]}"; do
  if [[ ! -d "$app" && -d "$HOME/Applications/${app##*/}" ]]; then
    app="$HOME/Applications/${app##*/}"
  fi
  if [[ -d "$app" ]]; then
    add_app_to_dock "$app"
  fi
done

# In all.sh, system-tweaks.sh restarts the Dock after applying its preferences.
if [[ "${1:-}" != --defer-restart ]]; then
  killall Dock >/dev/null 2>&1 || true
fi
