#!/usr/bin/env bash
# Try Nought (Hyprland + Quickshell) on Zorin/Ubuntu without touching yadm-owned configs.
set -euo pipefail

NOUGHT_DIR="$HOME/hypr_nothing"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
MARKER="$CONFIG_DIR/.nought-installed"
STAMP="$(date +%Y%m%d-%H%M%S)"

if [ -d "$NOUGHT_DIR/.git" ]; then
  git -C "$NOUGHT_DIR" pull --ff-only
else
  git clone --depth=1 https://github.com/0xbbuddha/Nought.git "$NOUGHT_DIR"
fi

# Only Nought-specific trees: starship.toml, fontconfig, kitty, mpv, fish and
# other yadm-owned configs are deliberately left alone.
for dir in quickshell/nothing hypr theme scripts; do
  dest="$CONFIG_DIR/$dir"
  if [ ! -f "$MARKER" ] && { [ -e "$dest" ] || [ -L "$dest" ]; }; then
    mv "$dest" "$dest.bak-$STAMP"
  fi
  mkdir -p "$dest"
  cp -a "$NOUGHT_DIR/$dir/." "$dest/"
done
touch "$MARKER"

# GDM reads /usr/share/wayland-sessions/*.desktop; no display manager switch.
sudo tee /usr/local/bin/nothing-session >/dev/null <<EOF
#!/usr/bin/env bash
exec "$NOUGHT_DIR/scripts/nothing-session.sh" "\$@"
EOF
sudo chmod 755 /usr/local/bin/nothing-session

sudo tee /usr/share/wayland-sessions/nothing.desktop >/dev/null <<'EOF'
[Desktop Entry]
Name=Nothing
Comment=Hyprland + Quickshell, Nothing OS theme
Exec=/usr/local/bin/nothing-session
TryExec=/usr/local/bin/nothing-session
Type=Application
DesktopNames=Hyprland
Keywords=tiling;wayland;compositor;nothing;
EOF
sudo chmod 644 /usr/share/wayland-sessions/nothing.desktop

echo "Nought installed. Log out and pick 'Nothing' in GDM's session menu."
