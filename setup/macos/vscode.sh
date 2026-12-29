#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
export PATH="$PATH:/opt/homebrew/bin:/usr/local/bin:/Applications/Visual Studio Code.app/Contents/Resources/app/bin:$HOME/Applications/Visual Studio Code.app/Contents/Resources/app/bin"
settings="$HOME/Library/Application Support/Code/User/settings.json"
if [[ ! -s "$settings" ]] || [[ "$(tr -d '[:space:]' < "$settings")" == '{}' ]]; then
  mkdir -p "$(dirname "$settings")"
  cp "$root/configs/vscode/settings.json" "$settings"
elif ! cmp -s "$root/configs/vscode/settings.json" "$settings"; then
  echo "Kept existing VS Code settings. Compare with $root/configs/vscode/settings.json to merge changes."
fi

extensions=(
  esbenp.prettier-vscode
  dbaeumer.vscode-eslint
  vue.volar
  stylelint.vscode-stylelint
  syler.sass-indented
  antfu.iconify
  github.vscode-pull-request-github
  openai.chatgpt
  mechatroner.rainbow-csv
  tomoki1207.pdf
  frigus02.vscode-sql-tagged-template-literals
  ms-python.python
  ms-python.vscode-pylance
  ms-python.black-formatter
  golang.go
  rust-lang.rust-analyzer
)

installed="$(code --list-extensions)"
if [[ -t 0 ]] && ! grep -Fxiq 'ms-dotnettools.csdevkit' <<< "$installed" &&
   gum confirm --default=false 'Install C# Dev Kit?'; then
  extensions+=(ms-dotnettools.csdevkit)
fi

args=()
for extension in "${extensions[@]}"; do
  if ! grep -Fxiq "$extension" <<< "$installed"; then
    args+=(--install-extension "$extension")
  fi
done
if (( ${#args[@]} )); then
  code "${args[@]}"
fi
