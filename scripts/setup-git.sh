#!/bin/zsh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT_DIR/scripts/utils.sh"

info "[3/6] Setting Git config"

git config --global user.name "eliza"
git config --global user.email "eliza.lin@hdrenewables.com"
git config --global init.defaultBranch main
git config --global pull.rebase false

ok "Git configured: $(git config --global user.name) <$(git config --global user.email)>"
