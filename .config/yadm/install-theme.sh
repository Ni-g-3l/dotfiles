#!/usr/bin/env bash
# Install/remove the Agata GTK + GNOME Shell theme (Gruvbox Dark).
set -euo pipefail

REPO="$HOME/.local/share/agata-gtk-theme"
STATE="$HOME/.local/state/agata-theme-prev"
SCHEMA=org.gnome.desktop.interface

if [[ "${1:-}" == "--remove" ]]; then
  if [ -f "$STATE" ]; then
    mapfile -t prev < "$STATE"
    [ -n "${prev[0]:-}" ] && gsettings set "$SCHEMA" gtk-theme "${prev[0]}"
    [ -n "${prev[1]:-}" ] && gsettings set org.gnome.shell.extensions.user-theme name "${prev[1]}"
    [ -n "${prev[2]:-}" ] && gsettings set "$SCHEMA" color-scheme "${prev[2]}"
    rm -f "$STATE"
  fi
  if [ -f "$REPO/install.sh" ]; then
    "$REPO/install.sh" remove gruvbox dark
    "$REPO/install.sh" remove-libadwaita
  fi
  exit 0
fi

if [ ! -f "$REPO/install.sh" ]; then
  rm -rf "$REPO"
  git clone --depth=1 https://github.com/deividsonorio/agata-gtk-theme.git "$REPO"
else
  git -C "$REPO" pull --ff-only
fi

if [ ! -f "$STATE" ]; then
  {
    gsettings get "$SCHEMA" gtk-theme | tr -d "'"
    gsettings get org.gnome.shell.extensions.user-theme name | tr -d "'"
    gsettings get "$SCHEMA" color-scheme | tr -d "'"
  } > "$STATE"
fi

"$REPO/install.sh" install gruvbox dark --libadwaita
gnome-extensions enable user-theme@gnome-shell-extensions.gcampax.github.com 2>/dev/null || true
gsettings set "$SCHEMA" gtk-theme 'Agata-Gruvbox-Dark'
gsettings set org.gnome.shell.extensions.user-theme name 'Agata-Gruvbox-Dark'
gsettings set "$SCHEMA" color-scheme 'prefer-dark'
echo "Agata-Gruvbox-Dark applied."
