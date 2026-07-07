#!/bin/zsh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT_DIR/scripts/utils.sh"

info "[1/6] Checking Homebrew"
load_brew

if command -v brew >/dev/null 2>&1; then
  ok "Homebrew already installed: $(brew -v | head -n 1)"
else
  info "Installing Homebrew"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  load_brew
fi

if ! command -v brew >/dev/null 2>&1; then
  fail "Homebrew installed but brew command is not available"
fi

if [[ -x /opt/homebrew/bin/brew ]]; then
  mkdir -p "$HOME"
  if ! grep -q '/opt/homebrew/bin/brew shellenv' "$HOME/.zprofile" 2>/dev/null; then
    echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> "$HOME/.zprofile"
  fi
fi

ok "Homebrew ready"
