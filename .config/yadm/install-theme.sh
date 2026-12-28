#!/usr/bin/env bash
# Apply the NothingOS GNOME theme files tracked by yadm in ~/.themes.
set -euo pipefail

STATE="$HOME/.local/state/nothing-gnome-prev"
if [ ! -f "$STATE" ]; then
  printf '%s\n%s\n' \
    "$(gsettings get org.gnome.desktop.interface gtk-theme | tr -d "'")" \
    "$(gsettings get org.gnome.shell.extensions.user-theme name | tr -d "'")" > "$STATE"
fi

gnome-extensions enable user-theme@gnome-shell-extensions.gcampax.github.com 2>/dev/null || true
gsettings set org.gnome.desktop.interface gtk-theme 'NothingOS-GTK'
gsettings set org.gnome.shell.extensions.user-theme name 'NothingOS-Shell'
