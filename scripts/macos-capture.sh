#!/usr/bin/env bash
# ==============================================================
# scripts/macos-capture.sh
# Reads your CURRENT macOS settings and prints them as
# "defaults write" commands ready to paste into macos.sh
#
# Usage: bash scripts/macos-capture.sh
# ==============================================================

read_default() {
  local domain="$1"
  local key="$2"
  local value
  value=$(defaults read "$domain" "$key" 2>/dev/null)
  echo "$value"
}

fmt() {
  local domain="$1"
  local key="$2"
  local value
  value=$(defaults read "$domain" "$key" 2>/dev/null)
  if [ -z "$value" ]; then
    echo "# defaults write $domain $key  [not set]"
    return
  fi
  # Detect type
  local type
  type=$(defaults read-type "$domain" "$key" 2>/dev/null | awk '{print $NF}')
  case "$type" in
    boolean) echo "defaults write $domain $key -bool $value" ;;
    integer) echo "defaults write $domain $key -int $value" ;;
    float)   echo "defaults write $domain $key -float $value" ;;
    string)  echo "defaults write $domain $key -string \"$value\"" ;;
    *)       echo "defaults write $domain $key \"$value\"" ;;
  esac
}

echo "# =============================================================="
echo "# macOS settings captured from: $(hostname)  $(date '+%Y-%m-%d')"
echo "# macOS: $(sw_vers -productVersion)  $(uname -m)"
echo "# =============================================================="
echo ""

echo "# --- Dock ---"
fmt com.apple.dock autohide
fmt com.apple.dock autohide-delay
fmt com.apple.dock autohide-time-modifier
fmt com.apple.dock show-recents
fmt com.apple.dock tilesize
fmt com.apple.dock mineffect
fmt com.apple.dock launchanim
fmt com.apple.dock orientation
fmt com.apple.dock magnification
fmt com.apple.dock largesize
echo ""

echo "# --- Finder ---"
fmt com.apple.finder ShowPathbar
fmt com.apple.finder ShowStatusBar
fmt com.apple.finder AppleShowAllFiles
fmt NSGlobalDomain AppleShowAllExtensions
fmt com.apple.finder FXPreferredViewStyle
fmt com.apple.finder FXDefaultSearchScope
fmt com.apple.desktopservices DSDontWriteNetworkStores
fmt com.apple.desktopservices DSDontWriteUSBStores
fmt com.apple.finder NewWindowTarget
fmt com.apple.finder NewWindowTargetPath
echo ""

echo "# --- Screenshots ---"
fmt com.apple.screencapture location
fmt com.apple.screencapture type
fmt com.apple.screencapture disable-shadow
fmt com.apple.screencapture show-thumbnail
echo ""

echo "# --- Keyboard ---"
fmt NSGlobalDomain KeyRepeat
fmt NSGlobalDomain InitialKeyRepeat
fmt NSGlobalDomain NSAutomaticSpellingCorrectionEnabled
fmt NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled
fmt NSGlobalDomain NSAutomaticDashSubstitutionEnabled
fmt NSGlobalDomain NSAutomaticCapitalizationEnabled
fmt NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled
fmt NSGlobalDomain AppleKeyboardUIMode
echo ""

echo "# --- Trackpad ---"
fmt com.apple.AppleMultitouchTrackpad Clicking
fmt com.apple.AppleMultitouchTrackpad TrackpadThreeFingerDrag
fmt com.apple.AppleMultitouchTrackpad Dragging
fmt com.apple.AppleMultitouchTrackpad TrackpadRightClick
fmt NSGlobalDomain com.apple.swipescrolldirection
echo ""

echo "# --- Menu Bar ---"
fmt com.apple.menuextra.battery ShowPercent
fmt com.apple.controlcenter "Battery" 2>/dev/null || true
echo ""

echo "# --- System ---"
fmt NSGlobalDomain NSDocumentSaveNewDocumentsToCloud
fmt com.apple.CrashReporter DialogType
fmt NSGlobalDomain AppleInterfaceStyle
fmt NSGlobalDomain AppleAccentColor
fmt NSGlobalDomain NSTableViewDefaultSizeMode
echo ""

echo "# --- Mission Control / Spaces ---"
fmt com.apple.dock mru-spaces
fmt com.apple.dock expose-animation-duration
fmt com.apple.dock showhidden
echo ""
