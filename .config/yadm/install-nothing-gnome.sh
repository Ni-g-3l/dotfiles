#!/usr/bin/env bash
# Apply the NothingOS GTK + GNOME Shell CSS from HyenaDesign/nothingos-gnome-manjaro.
# Eww (X11-only), Conky and Alacritty configs are intentionally skipped.
set -euo pipefail

REPO="$HOME/nothingos-gnome-manjaro"
THEMES="$HOME/.themes"
STATE="$HOME/.local/state/nothing-gnome-prev"

if [ -d "$REPO/.git" ]; then
  git -C "$REPO" pull --ff-only
else
  git clone --depth=1 https://github.com/HyenaDesign/nothingos-gnome-manjaro.git "$REPO"
fi

if [ ! -f "$STATE" ]; then
  printf '%s\n%s\n' \
    "$(gsettings get org.gnome.desktop.interface gtk-theme | tr -d "'")" \
    "$(gsettings get org.gnome.shell.extensions.user-theme name | tr -d "'")" > "$STATE"
fi

mkdir -p "$THEMES/NothingOS-GTK/gtk-3.0/assets" "$THEMES/NothingOS-Shell/gnome-shell/assets"
cp "$REPO/gtk-theme/gtk.css" "$THEMES/NothingOS-GTK/gtk-3.0/gtk.css"
cp "$REPO/shell-theme/gnome-shell.css" "$THEMES/NothingOS-Shell/gnome-shell/gnome-shell.css"
for dir in "$THEMES/NothingOS-GTK/gtk-3.0/assets" "$THEMES/NothingOS-Shell/gnome-shell/assets"; do
  cat > "$dir/dot-pattern.svg" <<'EOF'
<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24">
  <circle cx="2" cy="2" r="1" fill="#ffffff" fill-opacity="0.08"/>
</svg>
EOF
done

mkdir -p "$HOME/Pictures/NothingOS"
cp -a "$REPO/wallpapers/." "$HOME/Pictures/NothingOS/"

gnome-extensions enable user-theme@gnome-shell-extensions.gcampax.github.com 2>/dev/null || true
gsettings set org.gnome.desktop.interface gtk-theme 'NothingOS-GTK'
gsettings set org.gnome.shell.extensions.user-theme name 'NothingOS-Shell'
echo "NothingOS GNOME theme applied."
