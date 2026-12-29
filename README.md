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
