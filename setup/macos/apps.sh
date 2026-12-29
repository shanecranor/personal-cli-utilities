#!/usr/bin/env bash
set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
  if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
  else
    echo "Homebrew is required. Run setup/macos/install-dev.sh first." >&2
    exit 1
  fi
fi

# Each entry pairs the app bundle name with its Homebrew cask.
defaults=(
  "Google Chrome:google-chrome"
  "Firefox:firefox"
  "Visual Studio Code:visual-studio-code"
  "Itsycal:itsycal"
  "Raycast:raycast"
  "ChatGPT:chatgpt"
)
optional=(
  "Slack:slack"
  "Discord:discord"
  "Spotify:spotify"
  "Obsidian:obsidian"
  "Beekeeper Studio:beekeeper-studio"
  "BetterDisplay:betterdisplay"
  "Radix:radix"
  "BambuStudio:bambu-studio"
  "Amazon Photos:amazon-photos"
  "Parsec:parsec"
)

installed_casks="$(brew list --cask -1)"
is_installed() {
  local app="${1%:*}.app" cask="${1#*:}"
  [[ -d "/Applications/$app" || -d "$HOME/Applications/$app" ]] ||
    grep -Fxq "$cask" <<< "$installed_casks"
}

for entry in "${defaults[@]}"; do
  if ! is_installed "$entry"; then
    brew install --cask "${entry#*:}"
  fi
done

choices=()
for entry in "${optional[@]}"; do
  if ! is_installed "$entry"; then
    choices+=("${entry/BambuStudio/Bambu Studio}")
  fi
done

if (( ${#choices[@]} > 0 )); then
  if ! command -v gum >/dev/null 2>&1; then
    brew install gum
  fi
  selected="$(gum choose --no-limit --selected='*' --label-delimiter=':' \
    --height="${#choices[@]}" --header="Select optional apps to install" "${choices[@]}")"
  failed=()
  while IFS= read -r cask; do
    if [[ -n "$cask" ]] && ! brew install --cask "$cask"; then
      failed+=("$cask")
    fi
  done <<< "$selected"
  if (( ${#failed[@]} )); then
    echo "Setup will continue. Retry failed optional apps with: brew install --cask ${failed[*]}" >&2
  fi
fi

if ! is_installed "darktable:darktable"; then
  echo "Skipping darktable. Homebrew disabled its cask after a Gatekeeper check failed. See https://www.darktable.org/install/"
fi
