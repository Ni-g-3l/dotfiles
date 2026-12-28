#!/bin/sh
# Apply Gruvbox Dark terminal palette (terminalcolors.com) and Gruvbox-Dark icons.
set -eu

ICONS="$HOME/.icons/gruvbox-dark-icons-gtk"
if [ ! -d "$ICONS/.git" ]; then
  git clone --depth=1 https://github.com/jmattheis/gruvbox-dark-icons-gtk.git "$ICONS"
else
  git -C "$ICONS" pull --ff-only
fi

PROFILE="$(gsettings get org.gnome.Terminal.ProfilesList default | tr -d "'")"
[ -n "$PROFILE" ] || { echo "No GNOME Terminal default profile found" >&2; exit 1; }
KEY="org.gnome.Terminal.Legacy.Profile:/org/gnome/terminal/legacy/profiles:/:$PROFILE/"

gsettings set "$KEY" use-theme-colors false
gsettings set "$KEY" background-color '#282828'
gsettings set "$KEY" foreground-color '#ebdbb2'
gsettings set "$KEY" bold-color-same-as-fg true
gsettings set "$KEY" palette "['#282828', '#cc241d', '#98971a', '#d79921', '#458588', '#b16286', '#689d6a', '#a89984', '#928374', '#fb4934', '#b8bb26', '#fabd2f', '#83a598', '#d3869b', '#8ec07c', '#ebdbb2']"
gsettings set "$KEY" cursor-colors-set true
gsettings set "$KEY" cursor-background-color '#ebdbb2'
gsettings set "$KEY" cursor-foreground-color '#282828'
gsettings set "$KEY" highlight-colors-set true
gsettings set "$KEY" highlight-background-color '#ebdbb2'
gsettings set "$KEY" highlight-foreground-color '#282828'

gsettings set org.gnome.desktop.interface icon-theme 'gruvbox-dark-icons-gtk'
gsettings set org.gnome.desktop.interface cursor-theme 'Adwaita'
gsettings set org.gnome.desktop.interface font-name 'JetBrains Mono NL 10'
gsettings set org.gnome.desktop.interface document-font-name 'Sans 10'

# Gruvbox GTK/Shell theme: soft colors, 2px window outline, macOS buttons.
GTK_REPO="$HOME/.local/share/gruvbox-gtk-theme"
if [ ! -d "$GTK_REPO/.git" ]; then
  git clone --depth=1 https://github.com/Fausto-Korpsvart/Gruvbox-GTK-Theme.git "$GTK_REPO"
else
  git -C "$GTK_REPO" pull --ff-only
fi
"$GTK_REPO/themes/install.sh" -c dark --tweaks soft outline macos -l
gsettings set org.gnome.desktop.interface gtk-theme 'Gruvbox-Dark-Soft'
gsettings set org.gnome.shell.extensions.user-theme name 'Gruvbox-Dark-Soft'
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'

# Let Flatpak GTK3 apps see the theme too.
if command -v flatpak >/dev/null 2>&1; then
  flatpak override --user --filesystem="$HOME/.themes" --env=GTK_THEME=Gruvbox-Dark-Soft 2>/dev/null || true
fi

if command -v vicinae >/dev/null 2>&1; then
  vicinae theme set gruvbox-dark
fi

WALLPAPER="$HOME/Pictures/Wallpapers/gruvbox-wallhaven-2e2xyx.jpg"
if [ -f "$WALLPAPER" ]; then
  gsettings set org.gnome.desktop.background picture-uri "file://$WALLPAPER"
  gsettings set org.gnome.desktop.background picture-uri-dark "file://$WALLPAPER"
  gsettings set org.gnome.desktop.background picture-options 'zoom'
fi
echo "Gruvbox Dark terminal palette, icons and wallpaper applied."
