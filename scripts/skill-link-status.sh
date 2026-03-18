#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_DIR="$REPO_ROOT/.agents/skills"
CODEX_DIR="${CODEX_HOME:-$HOME/.codex}/skills"
PI_DIR="$HOME/.agents/skills"

check_one() {
  local source_dir="$1"
  local label="$2"
  local ok=0

  echo "[$label]"
  for skill_path in "$SRC_DIR"/*; do
    [[ -d "$skill_path" ]] || continue
    local name dest target
    name="$(basename "$skill_path")"
    dest="$source_dir/$name"
    if [[ -L "$dest" ]]; then
      target="$(readlink "$dest")"
      if [[ "$target" == "$skill_path" ]]; then
        echo "ok   $name"
      else
        echo "bad  $name -> $target"
        ok=1
      fi
    elif [[ -e "$dest" ]]; then
      echo "file $name (expected symlink)"
      ok=1
    else
      echo "miss $name"
      ok=1
    fi
  done
  echo
  return $ok
}

check_one "$CODEX_DIR" "codex"
check_one "$PI_DIR" "pi"

echo "[repo git status]"
git -C "$REPO_ROOT" status --short || true
