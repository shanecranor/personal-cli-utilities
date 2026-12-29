#!/usr/bin/env bash
set -euo pipefail

# Appearance and typing. Holding a key repeats it instead of opening the accent menu.
defaults write NSGlobalDomain AppleInterfaceStyle -string Dark
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false

# Dock and Mission Control
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-time-modifier -float 0
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock showhidden -bool true
defaults write com.apple.dock magnification -bool false
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock expose-group-apps -bool true
defaults write com.apple.dock expose-animation-duration -float 0.1
killall Dock >/dev/null 2>&1 || true

defaults write com.apple.WindowManager DisableTilingAnimations -bool true
defaults write com.apple.WindowManager EnableTiledWindowMargins -bool false
killall WindowManager >/dev/null 2>&1 || true

# Finder: columns, visible extensions and hidden files, search the current folder.
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder FXPreferredViewStyle -string clmv
defaults write com.apple.finder FXDefaultSearchScope -string SCcf
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false
killall Finder >/dev/null 2>&1 || true

defaults write com.apple.TextEdit RichText -bool false
defaults write com.apple.TextEdit SmartQuotes -bool false

defaults -currentHost write com.apple.controlcenter BatteryShowPercentage -bool true
killall ControlCenter >/dev/null 2>&1 || true
