#!/bin/zsh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"

chmod +x "$ROOT_DIR"/scripts/*.sh
"$ROOT_DIR/scripts/bootstrap-core.sh"
