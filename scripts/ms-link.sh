#!/usr/bin/env bash
set -euo pipefail

# --- Configurable paths (override via env vars if needed) ---
STEAM_ROOT="${STEAM_ROOT:-$HOME/.local/share/Steam}"
APP_ID="${APP_ID:-2487190}"
BASE_DIR="${MS_BASE_DIR:-$HOME/Games/MainSequence}"

LOCAL_MODS="$BASE_DIR/mods"
LOCAL_PAKS="$BASE_DIR/paks"
LOCAL_DESIGNS="$BASE_DIR/designs"

GAME_ROOT="$STEAM_ROOT/steamapps/common/Main Sequence/Windows/MainSequence"
GAME_MODS="$GAME_ROOT/Binaries/Win64/ue4ss/Mods"
GAME_PAKS="$GAME_ROOT/Content/Paks/~mods"
GAME_DESIGNS="$STEAM_ROOT/steamapps/compatdata/$APP_ID/pfx/drive_c/users/steamuser/AppData/Local/MainSequence/Saved/SaveGames/Designs"

link_mods() {
    if [[ ! -d "$GAME_MODS" ]]; then
        echo "ERROR: UE4SS Mods directory not found: $GAME_MODS" >&2
        exit 1
    fi

    echo "Linking mods: $LOCAL_MODS -> $GAME_MODS"
    shopt -s nullglob
    for mod in "$LOCAL_MODS"/*/; do
        mod="${mod%/}"
        name="$(basename "$mod")"
        target="$GAME_MODS/$name"

        if [[ -e "$target" && ! -L "$target" ]]; then
            echo "  SKIP (real dir/file exists): $name"
            continue
        fi

        ln -sfn "$mod" "$target"
        echo "  OK: $name"
    done
    shopt -u nullglob
}

link_paks() {
    if [[ ! -d "$LOCAL_PAKS" ]]; then
        echo "Skipping paks (not found): $LOCAL_PAKS"
        return 0
    fi

    local paks_parent
    paks_parent="$(dirname "$GAME_PAKS")"
    if [[ ! -d "$paks_parent" ]]; then
        echo "Skipping paks (game Paks dir not found): $paks_parent"
        return 0
    fi

    mkdir -p "$GAME_PAKS"
    echo "Linking paks: $LOCAL_PAKS -> $GAME_PAKS"

    shopt -s nullglob
    for item in "$LOCAL_PAKS"/*.pak "$LOCAL_PAKS"/*.utoc "$LOCAL_PAKS"/*.ucas; do
        [[ -f "$item" ]] || continue
        name="$(basename "$item")"
        target="$GAME_PAKS/$name"

        if [[ -e "$target" && ! -L "$target" ]]; then
            echo "  SKIP (real file exists): $name"
            continue
        fi

        ln -sfn "$item" "$target"
        echo "  OK: $name"
    done
    shopt -u nullglob
}

link_designs() {
    mkdir -p "$GAME_DESIGNS"

    echo "Linking designs: $LOCAL_DESIGNS -> $GAME_DESIGNS"
    shopt -s nullglob
    for design in "$LOCAL_DESIGNS"/*.sav; do
        [[ -f "$design" ]] || continue
        name="$(basename "$design")"
        target="$GAME_DESIGNS/$name"

        if [[ -e "$target" && ! -L "$target" ]]; then
            echo "  SKIP (real file exists): $name"
            continue
        fi

        ln -sfn "$design" "$target"
        echo "  OK: $name"
    done
    shopt -u nullglob
}

prune_broken() {
    echo "Checking for broken symlinks..."
    find "$GAME_MODS" "$GAME_PAKS" "$GAME_DESIGNS" -maxdepth 1 -xtype l -print -delete 2>/dev/null || true
}

case "${1:-all}" in
    mods)    link_mods ;;
    paks)    link_paks ;;
    designs) link_designs ;;
    prune)   prune_broken ;;
    all)     link_mods; echo; link_paks; echo; link_designs; echo; prune_broken ;;
    *)
        echo "Usage: $(basename "$0") [all|mods|paks|designs|prune]"
        exit 1
        ;;
esac
