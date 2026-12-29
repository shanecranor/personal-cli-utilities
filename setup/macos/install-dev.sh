#!/usr/bin/env bash
set -euo pipefail

if ! git --version >/dev/null 2>&1; then
  echo "Install Xcode Command Line Tools first with: xcode-select --install" >&2
  exit 1
fi

append_once() {
  local file="$1" line="$2"
  if [[ ! -f "$file" ]] || ! grep -Fxq "$line" "$file"; then
    printf '\n%s\n' "$line" >> "$file"
  fi
}

brew_bin="$(command -v brew || true)"
if [[ -z "$brew_bin" ]]; then
  if [[ "$(uname -m)" == arm64 ]]; then
    brew_bin=/opt/homebrew/bin/brew
  else
    brew_bin=/usr/local/bin/brew
  fi
  if [[ ! -x "$brew_bin" ]]; then
    installer="$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    /bin/bash -c "$installer"
  fi
fi
eval "$("$brew_bin" shellenv)"
append_once "$HOME/.zprofile" "eval \"\$($brew_bin shellenv)\""

# macOS ships Git, so check Homebrew explicitly for the version Twig needs.
if ! brew list --versions git >/dev/null; then
  brew install git
fi
if ! command -v git-twig >/dev/null 2>&1; then
  brew tap leostera/git-twig https://github.com/leostera/git-twig
  brew install leostera/git-twig/git-twig
fi

if ! command -v rg >/dev/null 2>&1; then
  brew install ripgrep
fi
for tool in gh jq uv fzf gum; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    brew install "$tool"
  fi
done
if ! command -v codex >/dev/null 2>&1; then
  brew install --cask codex
fi

mkdir -p "$HOME/.local/bin"
export PATH="$HOME/.local/bin:$PATH"
if [[ ! -x "$HOME/.local/bin/nm-dedupe" ]]; then
  curl -fsSL https://github.com/michaellocher/nm-dedupe/releases/latest/download/nm-dedupe-macos-universal.tar.gz |
    tar -xz -C "$HOME/.local/bin" nm-dedupe
fi

# Keep the user's .zshrc and skip the sample Oh My Zsh config on a fresh Mac.
zshrc="$HOME/.zshrc"
touch "$zshrc"
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  installer="$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$installer"
fi
theme_dir="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
if [[ ! -d "$theme_dir" ]]; then
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$theme_dir"
fi

configs="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../configs" && pwd)"
mkdir -p "$HOME/.config/personal-cli-utilities"
cp "$configs/shell.zsh" "$HOME/.config/personal-cli-utilities/shell.zsh"
if [[ ! -e "$HOME/.p10k.zsh" ]]; then
  cp "$configs/p10k.zsh" "$HOME/.p10k.zsh"
fi
if grep -q '^ZSH_THEME=' "$zshrc"; then
  sed -i '' 's|^ZSH_THEME=.*|ZSH_THEME="powerlevel10k/powerlevel10k"|' "$zshrc"
fi
append_once "$zshrc" 'source "$HOME/.config/personal-cli-utilities/shell.zsh"'

# Use the standalone Vite+ installer so we don't need Homebrew Node first.
vp_env="${XDG_CONFIG_HOME:-$HOME/.config}/vite-plus/env"
if [[ ! -f "$vp_env" ]] && ! command -v vp >/dev/null 2>&1; then
  curl -fsSL https://vite.plus | VP_NODE_MANAGER=yes bash
fi
if [[ ! -f "$vp_env" ]]; then
  vp env setup
fi
source "$vp_env"
append_once "$zshrc" ". \"$vp_env\""
vp env on
vp env default lts
