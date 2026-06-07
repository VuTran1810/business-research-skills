#!/usr/bin/env bash
# install.sh — copies all 24 skills into the user's Claude skills directory
set -euo pipefail

# Resolve target dir cross-platform
if [[ -n "${USERPROFILE:-}" ]]; then
  # Git Bash / MSYS on Windows
  TARGET="${USERPROFILE}/.claude/skills"
else
  TARGET="${HOME}/.claude/skills"
fi

# Normalize Windows backslashes if present
TARGET="${TARGET//\\//}"

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"

if [[ ! -d "$SRC_DIR" ]]; then
  echo "[install] ERROR: skills/ dir not found at $SRC_DIR" >&2
  exit 1
fi

mkdir -p "$TARGET"
echo "[install] Target: $TARGET"
echo "[install] Source: $SRC_DIR"
echo

count=0
for skill_dir in "$SRC_DIR"/*/; do
  name="$(basename "$skill_dir")"
  if [[ -d "$TARGET/$name" ]]; then
    echo "  [skip] $name (already installed — delete first to overwrite)"
    continue
  fi
  cp -r "$skill_dir" "$TARGET/"
  echo "  [ok]   $name"
  count=$((count + 1))
done

echo
echo "[install] Done. Installed $count new skills."
echo "[install] Trigger orchestrator with: /business-research <topic>"
