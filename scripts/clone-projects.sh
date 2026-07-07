#!/bin/zsh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT_DIR/scripts/utils.sh"

info "[6/6] Cloning projects"

WORKSPACE="$HOME/workspace"
mkdir -p "$WORKSPACE"

while IFS= read -r repo || [[ -n "$repo" ]]; do
  [[ -z "$repo" ]] && continue
  [[ "$repo" == \#* ]] && continue

  name="$(basename "$repo" .git)"
  target="$WORKSPACE/$name"

  if [[ -d "$target/.git" ]]; then
    ok "$name already exists, skip"
  else
    info "Cloning $name"
    git clone "$repo" "$target"
    ok "$name cloned"
  fi
done < "$ROOT_DIR/repos.txt"

ok "Projects path: $WORKSPACE"
