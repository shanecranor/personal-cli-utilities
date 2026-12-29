#!/usr/bin/env bash
set -euo pipefail

backup="${1:-${RAYCAST_BACKUP:-}}"
if [[ -n "$backup" ]]; then
  if [[ "$backup" != *.rayconfig || ! -f "$backup" ]]; then
    echo "Choose an existing Raycast .rayconfig export." >&2
    exit 1
  fi
  open -a Raycast "$backup"
  echo "Finish the import in Raycast. Rerun this script without a backup to check extensions."
  exit 0
fi

echo 'Restore your private .rayconfig with Raycast’s Import Settings & Data command.'
extensions=(visual-studio-code github firefox-tabs mozilla-firefox slack typer)
shopt -s nullglob
packages=("$HOME"/.config/raycast/extensions/*/package.json)
installed=""
if (( ${#packages[@]} )); then
  installed="$(jq -r '.name' "${packages[@]}")"
fi
for extension in "${extensions[@]}"; do
  if ! grep -Fxq "$extension" <<< "$installed"; then
    echo "Raycast extension not detected locally: $extension"
  fi
done
