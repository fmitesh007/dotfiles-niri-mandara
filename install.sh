#!/usr/bin/env bash
set -euo pipefail

# Install niri + mandara dotfiles.
# Usage:
#   ./install.sh            # copy configs into ~/.config (backs up existing)
#   ./install.sh --link     # symlink instead of copy
#   ./install.sh --dry-run  # show what would happen

MODE="copy"
DRY=0
for arg in "$@"; do
  case "$arg" in
    --link) MODE="link" ;;
    --dry-run) DRY=1 ;;
    -h|--help) sed -n '2,10p' "$0"; exit 0 ;;
    *) echo "Unknown arg: $arg" >&2; exit 1 ;;
  esac
done

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="${XDG_CONFIG_HOME:-$HOME/.config}"
TS="$(date +%Y%m%d-%H%M%S)"

say() { printf '%s\n' "$*"; }
run() { if [ "$DRY" -eq 1 ]; then say "[dry] $*"; else "$@"; fi; }

backup_if_exists() {
  local target="$1"
  if [ -e "$target" ] || [ -L "$target" ]; then
    local bak="${target}.bak-${TS}"
    say "backup: $target -> $bak"
    run mv "$target" "$bak"
  fi
}

install_dir() {
  local name="$1" # niri or mandara
  local src="$SRC/$name"
  local dst="$DEST/$name"
  [ -d "$src" ] || { echo "missing: $src" >&2; exit 1; }

  run mkdir -p "$DEST"
  backup_if_exists "$dst"

  if [ "$MODE" = "link" ]; then
    say "link: $dst -> $src"
    run ln -s "$src" "$dst"
  else
    say "copy: $src -> $dst"
    run cp -a "$src" "$dst"
  fi
}

say "Installing dotfiles (mode=$MODE) into $DEST"
install_dir niri
install_dir mandara

say
say "Done."
say "Notes:"
say "  - niri:   restart/reload niri to pick up config (niri auto-reloads on save)."
say "  - mandara: open Mandara or restart its service to apply."
say "  - mandara/config.toml contains my wallpaper/screenshots paths; update [wallpaper].source.path if needed."
say "  - Existing configs were backed up as *.bak-${TS}."
