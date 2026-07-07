#!/bin/zsh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT_DIR/scripts/utils.sh"

info "Developer Bootstrap started"

"$ROOT_DIR/scripts/install-homebrew.sh"
source "$ROOT_DIR/scripts/utils.sh"
load_brew

info "[2/6] Installing Brewfile packages"
brew bundle --file="$ROOT_DIR/Brewfile"
ok "Brewfile packages installed"

"$ROOT_DIR/scripts/setup-git.sh"
"$ROOT_DIR/scripts/setup-ssh.sh"
"$ROOT_DIR/scripts/install-node.sh"
"$ROOT_DIR/scripts/clone-projects.sh"

ok "Bootstrap complete"
echo ""
echo "請重新開啟 Terminal / iTerm2 後確認："
echo "node -v && npm -v && git --version"
echo ""
echo "手動安裝提醒："
echo "- Microsoft 365 Copilot：登入公司 Microsoft 365"
echo "- Google Antigravity：https://antigravity.google/"
echo "- FortiClient VPN：FortiClientVPN_7.4.3.4323_OnlineInstaller.dmg"
