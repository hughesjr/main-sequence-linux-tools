#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPTS_DIR="${REPO_DIR}/scripts"

BIN_DIR="${XDG_BIN_HOME:-${HOME}/.local/bin}"
STATE_DIR="${XDG_STATE_HOME:-${HOME}/.local/state}/main-sequence"
BACKUP_DIR="${XDG_DATA_HOME:-${HOME}/.local/share}/main-sequence/backups"
GAME_DIR="${MAIN_SEQ_DIR:-${HOME}/Games/MainSequence}"
GAME_DIRS=(
  "${GAME_DIR}/backups"
  "${GAME_DIR}/designs"
  "${GAME_DIR}/downloads"
  "${GAME_DIR}/mods"
  "${GAME_DIR}/paks"
)

usage() {
  cat <<'EOF'
Usage: ./install.sh [--uninstall] [--dry-run]

Installs ms-link.sh and ms-backup.sh symlinks into ~/.local/bin and
ensures XDG and ~/Games/MainSequence directories exist.
EOF
}

DRY_RUN=0
UNINSTALL=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run) DRY_RUN=1 ;;
    --uninstall) UNINSTALL=1 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 2 ;;
  esac
  shift
done

run() {
  if [[ "$DRY_RUN" -eq 1 ]]; then
    printf '[dry-run] %s\n' "$*"
  else
    "$@"
  fi
}

SCRIPTS=(ms-link.sh ms-backup.sh)

if [[ "$UNINSTALL" -eq 1 ]]; then
  for name in "${SCRIPTS[@]}"; do
    target="${BIN_DIR}/${name}"
    if [[ -L "$target" ]]; then
      run rm -f "$target"
      echo "Removed symlink: $target"
    fi
  done
  exit 0
fi

run mkdir -p "$BIN_DIR" "$STATE_DIR" "$BACKUP_DIR" "${GAME_DIRS[@]}"

for name in "${SCRIPTS[@]}"; do
  src="${SCRIPTS_DIR}/${name}"
  dest="${BIN_DIR}/${name}"

  if [[ ! -f "$src" ]]; then
    echo "Missing script: $src" >&2
    exit 1
  fi

  run chmod +x "$src"
  run ln -sfn "$src" "$dest"
  echo "Linked: $dest -> $src"
done

case ":${PATH}:" in
  *":${BIN_DIR}:"*) ;;
  *) echo "Note: ${BIN_DIR} is not currently in PATH." >&2 ;;
esac
