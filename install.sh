#!/usr/bin/env bash
# ==============================================================
# install.sh — Bootstrap macOS dotfiles
#
# Usage:
#   ./install.sh               # Full setup
#   ./install.sh --check       # Dry run, no changes made
#   ./install.sh --config-only # Apply dotfiles only, skip Homebrew
# ==============================================================

set -euo pipefail

# --- Flags ---
DRY_RUN=false
CONFIG_ONLY=false

for arg in "$@"; do
  case $arg in
    --check)        DRY_RUN=true ;;
    --config-only)  CONFIG_ONLY=true ;;
    --help|-h)
      echo "Usage: ./install.sh [--check] [--config-only]"
      echo ""
      echo "  --check        Dry run — show what would happen, no changes"
      echo "  --config-only  Skip Homebrew, only apply dotfiles via chezmoi"
      exit 0
      ;;
  esac
done

# --- Helpers ---
BOLD="\033[1m"
GREEN="\033[0;32m"
YELLOW="\033[0;33m"
RED="\033[0;31m"
RESET="\033[0m"

info()   { echo -e "  ${BOLD}[·]${RESET} $*"; }
ok()     { echo -e "  ${GREEN}[✓]${RESET} $*"; }
warn()   { echo -e "  ${YELLOW}[!]${RESET} $*"; }
error()  { echo -e "  ${RED}[✗]${RESET} $*" >&2; }
dryrun() { echo -e "  ${YELLOW}[dry]${RESET} Would run: $*"; }

run() {
  if [ "$DRY_RUN" = true ]; then
    dryrun "$*"
  else
    eval "$*"
  fi
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ==============================================================
echo ""
echo -e "  ${BOLD}╔══════════════════════════════════════╗${RESET}"
echo -e "  ${BOLD}║     dotfiles bootstrap installer     ║${RESET}"
echo -e "  ${BOLD}╚══════════════════════════════════════╝${RESET}"
echo ""

[ "$DRY_RUN"     = true ] && warn "Dry run mode — no changes will be made"
[ "$CONFIG_ONLY" = true ] && warn "Config-only mode — skipping Homebrew"
echo ""

# ==============================================================
# 1. macOS check
# ==============================================================
if [[ "$(uname)" != "Darwin" ]]; then
  error "This script only runs on macOS."
  exit 1
fi
ok "macOS $(sw_vers -productVersion)"

# ==============================================================
# 2. Xcode Command Line Tools
# ==============================================================
if ! xcode-select -p &>/dev/null; then
  info "Installing Xcode Command Line Tools..."
  run "xcode-select --install"
  if [ "$DRY_RUN" = false ]; then
    echo "  Press Enter once Xcode CLT installation is complete..."
    read -r
  fi
else
  ok "Xcode Command Line Tools"
fi

# ==============================================================
# 3. Homebrew
# ==============================================================
if [ "$CONFIG_ONLY" = false ]; then
  if ! command -v brew &>/dev/null; then
    info "Installing Homebrew..."
    run '/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"'

    # Apple Silicon: add brew to PATH
    if [ "$DRY_RUN" = false ] && [[ "$(uname -m)" == "arm64" ]]; then
      eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
  else
    ok "Homebrew $(brew --version | head -1)"
  fi

  # Install from Brewfile
  if [ -f "$SCRIPT_DIR/Brewfile" ]; then
    info "Installing packages from Brewfile..."
    run "brew bundle install --file='$SCRIPT_DIR/Brewfile' --no-lock"
    ok "Brewfile packages installed"
  else
    warn "Brewfile not found, skipping"
  fi
fi

# ==============================================================
# 4. chezmoi — apply dotfiles
# ==============================================================
if ! command -v chezmoi &>/dev/null; then
  info "Installing chezmoi..."
  run "brew install chezmoi"
fi
ok "chezmoi $(chezmoi --version 2>/dev/null | head -1 || echo '')"

info "Applying dotfiles from $SCRIPT_DIR..."
run "chezmoi init --source '$SCRIPT_DIR' --apply"
ok "Dotfiles applied"

# ==============================================================
# 5. macOS defaults (optional)
# ==============================================================
if [ -f "$SCRIPT_DIR/scripts/macos.sh" ]; then
  echo ""
  read -rp "  Apply macOS system defaults? (Dock, Finder, keyboard...) [y/N] " apply_macos
  if [[ "$apply_macos" =~ ^[Yy]$ ]]; then
    info "Applying macOS defaults..."
    run "bash '$SCRIPT_DIR/scripts/macos.sh'"
    ok "macOS defaults applied"
  else
    info "Skipped — run manually later: bash scripts/macos.sh"
  fi
fi

# ==============================================================
# 6. Set fish as default shell
# ==============================================================
FISH_PATH="$(which fish 2>/dev/null || echo '')"

if [ -n "$FISH_PATH" ]; then
  if ! grep -qF "$FISH_PATH" /etc/shells; then
    info "Adding fish to /etc/shells..."
    run "echo '$FISH_PATH' | sudo tee -a /etc/shells"
  fi

  if [ "$SHELL" != "$FISH_PATH" ]; then
    info "Setting fish as default shell..."
    run "chsh -s '$FISH_PATH'"
    ok "Default shell set to fish"
  else
    ok "fish is already the default shell"
  fi
else
  warn "fish not found — skipping default shell change"
fi

# ==============================================================
# Done
# ==============================================================
echo ""
echo -e "  ${GREEN}${BOLD}✓ Setup complete!${RESET}"
echo ""
echo "  Next steps:"
echo "  1. Open a new terminal (fish will be your default shell)"
echo "  2. Run: mise install      (install language runtimes)"
echo "  3. Open Claude Code and run /dotfiles-sync to sync future config changes"
echo ""
