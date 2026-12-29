#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
profile="$root/configs/terminal/Clear-Dark.terminal"
name="$(plutil -extract name raw "$profile")"

defaults write com.apple.Terminal "Window Settings" -dict-add "$name" "$(cat "$profile")"
defaults write com.apple.Terminal "Default Window Settings" -string "$name"
defaults write com.apple.Terminal "Startup Window Settings" -string "$name"
echo "Set Terminal's default and startup profile to $name. Reopen Terminal to apply it."
