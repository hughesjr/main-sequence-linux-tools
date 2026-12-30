# Main Sequence Linux/Proton Tools

Minimal, XDG-compliant CLI helpers for managing **Main Sequence** (Steam AppID `2487190`) on Linux with Proton.

## Target Environment

- **OS:** Nobara Linux (Fedora base)
- **Desktop / Compositor:** KDE Plasma on Wayland (`WAYLAND_DISPLAY=wayland-1`, HDR10)
- **GPU:** AMD Radeon RX 6800 XT
- **Compatibility:** Proton-GE (no `gamescope` wrapper)

## Scripts

- **`scripts/ms-link.sh`** — Manages symlinks and paths between the Steam Proton prefix (`compatdata/2487190/pfx`) and your local workspace/data directories.
- **`scripts/ms-backup.sh`** — Creates timestamped backups of saves, configs, and linked state following XDG conventions.

## Installation

Symlink the scripts into `~/.local/bin` (assuming it is on your `PATH`):

```bash
mkdir -p "$HOME/.local/bin"
chmod +x scripts/ms-link.sh scripts/ms-backup.sh
ln -sf "$(pwd)/scripts/ms-link.sh" "$HOME/.local/bin/ms-link.sh"
ln -sf "$(pwd)/scripts/ms-backup.sh" "$HOME/.local/bin/ms-backup.sh"
```

## Directory Layout

Running `./install.sh` creates the symlinks and base directories (safe to re-run):

| Path | Purpose |
| :--- | :--- |
| `~/.local/bin/ms-link.sh` | Symlink to `scripts/ms-link.sh` |
| `~/.local/bin/ms-backup.sh` | Symlink to `scripts/ms-backup.sh` |
| `~/.local/state/main-sequence/` | XDG state/runtime directory |
| `~/.local/share/main-sequence/backups/` | XDG backup archive directory |
| `~/Games/MainSequence/backups/` | Game-adjacent backup directory |
| `~/Games/MainSequence/designs/` | Ship/design files |
| `~/Games/MainSequence/downloads/` | Downloaded archives (e.g., mods, UE4SS) |
| `~/Games/MainSequence/mods/` | Extracted mods managed/linked for the game |
| `~/Games/MainSequence/paks/` | Extracted pak files managed/linked for the game |

## Modding / UE4SS Experimental

If you plan to run Unreal Engine mods with *Main Sequence* under Proton, see the step-by-step guide in [docs/ue4ss-experimental.md](docs/ue4ss-experimental.md).

## Wiki

- [Manual Nexus Mods Walkthrough (`.pak` and UE4SS)](../../wiki/)

## Steam Launch Options (Required for UE4SS)

If you are using UE4SS mods, Proton needs `WINEDLLOVERRIDES` set so it loads the proxy `dwmapi.dll` instead of the built-in Wine version.

In Steam: **Right-click *Main Sequence* → Properties → General → Launch Options** and add:

~~~text
WINEDLLOVERRIDES="dwmapi=n,b" %command%
~~~

- Pure `.pak` mods and ship designs do not require this launch option—only UE4SS.
- If you already run other Proton/overlay variables before `%command%`, space-separate them together in the same launch line.
