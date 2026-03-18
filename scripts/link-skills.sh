#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_DIR="$REPO_ROOT/.agents/skills"
CODEX_DIR="${CODEX_HOME:-$HOME/.codex}/skills"
PI_DIR="$HOME/.agents/skills"

mkdir -p "$CODEX_DIR" "$PI_DIR"

link_skill() {
  local name="$1"
  local src="$SRC_DIR/$name"
  local dest="$2/$name"

  if [[ ! -d "$src" ]]; then
    echo "missing source skill: $src" >&2
    exit 1
  fi

  if [[ -L "$dest" ]]; then
    local current
    current="$(readlink "$dest")"
    if [[ "$current" == "$src" ]]; then
      echo "ok   $dest -> $src"
      return
    fi
    rm "$dest"
  elif [[ -e "$dest" ]]; then
    echo "refusing to overwrite non-symlink: $dest" >&2
    exit 1
  fi

  ln -s "$src" "$dest"
  echo "link $dest -> $src"
}

for skill_path in "$SRC_DIR"/*; do
  [[ -d "$skill_path" ]] || continue
  skill_name="$(basename "$skill_path")"
  link_skill "$skill_name" "$CODEX_DIR"
  link_skill "$skill_name" "$PI_DIR"
done
