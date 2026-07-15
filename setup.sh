#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${HOME}/.claude"

link() {
  local src="${REPO_DIR}/$1"
  local dst="${CLAUDE_DIR}/$1"

  if [ -L "${dst}" ]; then
    rm "${dst}"
  elif [ -e "${dst}" ]; then
    echo "backing up ${dst} -> ${dst}.bak"
    mv "${dst}" "${dst}.bak"
  fi

  mkdir -p "$(dirname "${dst}")"
  ln -s "${src}" "${dst}"
  echo "linked ${dst} -> ${src}"
}

link CLAUDE.md
link MEMORY.md
link memory
