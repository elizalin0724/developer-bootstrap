#!/bin/zsh
set -euo pipefail

info() { echo "==> $1"; }
ok() { echo "✔ $1"; }
warn() { echo "⚠ $1"; }
fail() { echo "✖ $1"; exit 1; }

load_brew() {
  if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi
}
