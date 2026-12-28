#!/usr/bin/env bash
# Apply the Nothing OS GNOME look (GTK3/4/libadwaita, Shell, icons, fonts).
set -euo pipefail

STATE="$HOME/.local/state/nothing-gnome-prev"
SCHEMA=org.gnome.desktop.interface
if [ ! -f "$STATE" ]; then
  {
    gsettings get "$SCHEMA" gtk-theme | tr -d "'"
    gsettings get org.gnome.shell.extensions.user-theme name | tr -d "'"
    gsettings get "$SCHEMA" icon-theme | tr -d "'"
    gsettings get "$SCHEMA" font-name | tr -d "'"
    gsettings get "$SCHEMA" document-font-name | tr -d "'"
    gsettings get "$SCHEMA" color-scheme | tr -d "'"
  } > "$STATE"
fi

gsettings set "$SCHEMA" color-scheme 'prefer-dark'

gnome-extensions enable user-theme@gnome-shell-extensions.gcampax.github.com 2>/dev/null || true
gsettings set "$SCHEMA" gtk-theme 'NothingOS-GTK'
gsettings set org.gnome.shell.extensions.user-theme name 'NothingOS-Shell'
gsettings set "$SCHEMA" icon-theme 'Papirus-Dark'
gsettings set "$SCHEMA" font-name 'Inter 11'
gsettings set "$SCHEMA" document-font-name 'Space Grotesk 11'
