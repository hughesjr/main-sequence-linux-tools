#!/usr/bin/env bash
set -euo pipefail

# --- Configurable paths (override via env vars if needed) ---
STEAM_ROOT="${STEAM_ROOT:-$HOME/.local/share/Steam}"
APP_ID="${APP_ID:-2487190}"
BASE_DIR="${MS_BASE_DIR:-$HOME/Games/MainSequence}"

SAVED_DIR="$STEAM_ROOT/steamapps/compatdata/$APP_ID/pfx/drive_c/users/steamuser/AppData/Local/MainSequence/Saved"
BACKUP_DIR="$BASE_DIR/backups"
CRC_DIR="$SAVED_DIR/Config/CrashReportClient"

do_backup() {
    if [[ ! -d "$SAVED_DIR" ]]; then
        echo "ERROR: Saved directory not found: $SAVED_DIR" >&2
        exit 1
    fi

    mkdir -p "$BACKUP_DIR"

    local ts archive
    ts="$(date +%Y%m%d-%H%M%S)"
    archive="$BACKUP_DIR/mainsequence-save-$ts.tar.gz"

    # Build list of paths relative to $SAVED_DIR
    local targets=()
    [[ -d "$SAVED_DIR/SaveGames" ]] && targets+=("SaveGames")
    [[ -f "$SAVED_DIR/Config/Windows/GameUserSettings.ini" ]] && targets+=("Config/Windows/GameUserSettings.ini")
    [[ -f "$SAVED_DIR/Config/Windows/Input.ini" ]] && targets+=("Config/Windows/Input.ini")

    if [[ ${#targets[@]} -eq 0 ]]; then
        echo "ERROR: Nothing found to back up in $SAVED_DIR" >&2
        exit 1
    fi

    echo "Creating backup: $archive"
    # Note: without -h, tar stores symlinks as links rather than duplicating designs/
    # Or add --exclude for symlinks if you want only game-managed files.
    tar -czf "$archive" -C "$SAVED_DIR" "${targets[@]}"
    echo "Done ($(du -h "$archive" | cut -f1))."
}

do_clean() {
    if [[ ! -d "$CRC_DIR" ]]; then
        echo "CrashReportClient directory not found, nothing to clean."
        return 0
    fi

    echo "Removing UECC-Windows-* folders in $CRC_DIR..."
    find "$CRC_DIR" -maxdepth 1 -type d -name 'UECC-Windows-*' -print -exec rm -rf {} +
    echo "Clean complete."
}

do_restore() {
    local archive="${1:-}"

    if [[ -z "$archive" ]]; then
        archive="$(ls -1t "$BACKUP_DIR"/mainsequence-save-*.tar.gz 2>/dev/null | head -n 1 || true)"
    fi

    if [[ -z "$archive" || ! -f "$archive" ]]; then
        echo "ERROR: No backup archive found to restore." >&2
        exit 1
    fi

    echo "Archive: $archive"
    echo "Target:  $SAVED_DIR"
    read -r -p "Overwrite existing SaveGames/config in Saved/? [y/N] " confirm
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        echo "Restore cancelled."
        return 0
    fi

    mkdir -p "$SAVED_DIR"
    tar -xzf "$archive" -C "$SAVED_DIR"
    echo "Restore complete."
}

do_list() {
    if [[ ! -d "$BACKUP_DIR" ]]; then
        echo "No backups directory found at $BACKUP_DIR."
        return 0
    fi

    local archives=()
    mapfile -t archives < <(ls -1t "$BACKUP_DIR"/mainsequence-save-*.tar.gz 2>/dev/null || true)

    if [[ ${#archives[@]} -eq 0 ]]; then
        echo "No backup archives found in $BACKUP_DIR."
        return 0
    fi

    echo "Backups in $BACKUP_DIR (newest first):"
    printf "  %-8s  %-19s  %s\n" "SIZE" "DATE" "FILE"
    printf "  %-8s  %-19s  %s\n" "--------" "-------------------" "-------------------------------------"
    for f in "${archives[@]}"; do
        local size mtime name
        size="$(du -h "$f" | cut -f1)"
        mtime="$(date -r "$f" '+%Y-%m-%d %H:%M:%S')"
        name="$(basename "$f")"
        printf "  %-8s  %-19s  %s\n" "$size" "$mtime" "$name"
    done
}

case "${1:-backup}" in
    backup)  do_backup ;;
    restore) do_restore "${2:-}" ;;
    list)    do_list ;;
    clean)   do_clean ;;
    all)     do_backup; echo; do_clean ;;
    *)
        echo "Usage: $(basename "$0") [backup|restore [archive]|list|clean|all]"
        exit 1
        ;;
esac
