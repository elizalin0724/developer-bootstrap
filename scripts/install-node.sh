#!/bin/zsh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT_DIR/scripts/utils.sh"

info "[5/6] Installing Node.js LTS via nvm"

export NVM_DIR="$HOME/.nvm"
mkdir -p "$NVM_DIR"

if ! grep -q 'NVM_DIR' "$HOME/.zshrc" 2>/dev/null; then
  cat >> "$HOME/.zshrc" <<'ZSHRC'

export NVM_DIR="$HOME/.nvm"
if [ -s "/opt/homebrew/opt/nvm/nvm.sh" ]; then
  . "/opt/homebrew/opt/nvm/nvm.sh"
elif [ -s "/usr/local/opt/nvm/nvm.sh" ]; then
  . "/usr/local/opt/nvm/nvm.sh"
fi
ZSHRC
fi

if [[ -s "/opt/homebrew/opt/nvm/nvm.sh" ]]; then
  . "/opt/homebrew/opt/nvm/nvm.sh"
elif [[ -s "/usr/local/opt/nvm/nvm.sh" ]]; then
  . "/usr/local/opt/nvm/nvm.sh"
else
  fail "nvm not found"
fi

nvm install --lts >/dev/null
nvm alias default 'lts/*' >/dev/null
nvm use --lts >/dev/null

ok "Node: $(node -v), npm: $(npm -v)"
