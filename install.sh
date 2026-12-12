#!/usr/bin/env bash
set -euo pipefail

# Install bspwm-conf into ~/.config
# Creates timestamped backups of existing configs before overwriting.

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
BACKUP_DIR="$CONFIG_DIR/bspwm-conf-backup-$(date +%Y%m%d-%H%M%S)"

components=(bspwm sxhkd polybar picom rofi)

echo "==> Repo:   $REPO_DIR"
echo "==> Config: $CONFIG_DIR"
echo

mkdir -p "$CONFIG_DIR"

need_backup=false
for name in "${components[@]}"; do
  if [ -e "$CONFIG_DIR/$name" ]; then
    need_backup=true
    break
  fi
done

if [ "$need_backup" = true ]; then
  echo "==> Creating backup: $BACKUP_DIR"
  mkdir -p "$BACKUP_DIR"
  for name in "${components[@]}"; do
    if [ -e "$CONFIG_DIR/$name" ]; then
      cp -a "$CONFIG_DIR/$name" "$BACKUP_DIR/"
      echo "    backed up: $name"
    fi
  done
  echo
fi

echo "==> Installing configs..."
for name in "${components[@]}"; do
  if [ ! -d "$REPO_DIR/$name" ]; then
    echo "    skip: $name (not found in repo)"
    continue
  fi

  mkdir -p "$CONFIG_DIR/$name"
  cp -a "$REPO_DIR/$name/." "$CONFIG_DIR/$name/"
  echo "    installed: $name"
done

echo
echo "==> Setting executable permissions..."
chmod +x "$CONFIG_DIR/bspwm/bspwmrc" 2>/dev/null || true
chmod +x "$CONFIG_DIR/bspwm/"*.sh 2>/dev/null || true
chmod +x "$CONFIG_DIR/polybar/launch.sh" 2>/dev/null || true

echo
echo "Done."
echo "If BSPWM is already running, reload with: bspc wm -r"
