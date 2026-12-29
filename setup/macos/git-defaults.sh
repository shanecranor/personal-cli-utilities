#!/usr/bin/env bash
set -euo pipefail

git config --global init.defaultBranch main
echo "Configured git init to start new repositories on main"

# show the most recently committed branches first
git config --global branch.sort -committerdate

echo "Configured git branch listing to sort by most recent commit"

# Prune deleted remote branches whenever you fetch
git config --global fetch.prune true
echo "Configured git fetch to prune deleted remote branches"

# Keep local tags even when they don't exist on the remote.
git config --global fetch.pruneTags false
echo "Disabled automatic tag pruning"

git config --global pull.ff only
echo "Configured git pull to fast-forward only"

git config --global rerere.enabled true
echo "Enabled reuse of recorded conflict resolutions"

# Fill in missing global identity fields from the active GitHub.com account.
name="$(git config --global --get user.name || true)"
email="$(git config --global --get user.email || true)"
if [[ -n "$name" && -n "$email" ]]; then
  exit 0
fi

# install-dev.sh runs in a separate shell on a new Mac.
export PATH="$PATH:/opt/homebrew/bin:/usr/local/bin"
if ! command -v gh >/dev/null || ! command -v jq >/dev/null; then
  echo "Skipping Git identity setup. Run setup/macos/install-dev.sh first." >&2
  exit 0
fi

if ! gh auth status --active --hostname github.com >/dev/null 2>&1; then
  if [[ -t 0 ]] && read -r -p "Sign in to GitHub to configure Git author details? [Y/n] " reply &&
    [[ -z "$reply" || "$reply" == [Yy] ]]; then
    gh auth login --hostname github.com
  else
    echo "Skipping Git identity setup. Run git-defaults.sh again after gh auth login."
    exit 0
  fi
fi

profile="$(gh api --hostname github.com user)"
if [[ -z "$name" ]]; then
  name="$(jq -er '(.name | select(. != "")) // .login' <<< "$profile")"
  git config --global user.name "$name"
fi
if [[ -z "$email" ]]; then
  email="$(jq -er '"\(.id)+\(.login)@users.noreply.github.com"' <<< "$profile")"
  git config --global user.email "$email"
fi
echo "Configured Git author: $name <$email>"
