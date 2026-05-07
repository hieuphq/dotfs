#!/usr/bin/env bash
# ==============================================================
# scripts/macos.sh — macOS system defaults
# Safe to re-run. Some changes require logout or restart.
# ==============================================================

set -e

echo "  Applying macOS defaults..."

# ==============================================================
# Dock
# ==============================================================
# defaults write com.apple.dock autohide -bool true
# defaults write com.apple.dock autohide-delay -float 0
# defaults write com.apple.dock autohide-time-modifier -float 0.3
# defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock tilesize -int 33
# defaults write com.apple.dock mineffect  [not set]
defaults write com.apple.dock launchanim -bool false
defaults write com.apple.dock orientation -string "left"
defaults write com.apple.dock magnification -bool 0
defaults write com.apple.dock largesize -float 16

# ==============================================================
# Finder
# ==============================================================
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder FXPreferredViewStyle -string "clmv"       # column view
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"       # search current folder
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true
defaults write com.apple.finder NewWindowTarget -string "PfHm"            # open home folder

# ==============================================================
# Screenshots
# ==============================================================
mkdir -p "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture type -string "png"
defaults write com.apple.screencapture disable-shadow -bool true
defaults write com.apple.screencapture show-thumbnail -bool false

# ==============================================================
# Keyboard
# ==============================================================
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool true
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false

# ==============================================================
# Trackpad
# ==============================================================
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true       # tap to click
defaults write com.apple.AppleMultitouchTrackpad TrackpadThreeFingerDrag -bool 1
defaults write com.apple.AppleMultitouchTrackpad Dragging -bool 0
defaults write com.apple.AppleMultitouchTrackpad TrackpadRightClick -bool 1
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

# ==============================================================
# System
# ==============================================================
defaults write com.apple.menuextra.battery ShowPercent -bool true
defaults write com.apple.systempreferences NSQuitAlwaysKeepsWindows -bool false
defaults write com.apple.CrashReporter DialogType -string "none"
defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false  # save to disk, not iCloud

# ==============================================================
# Restart affected apps
# ==============================================================
for app in "Dock" "Finder" "SystemUIServer"; do
  killall "$app" &>/dev/null || true
done

echo "  Done. Some changes require logout or restart to take effect."
