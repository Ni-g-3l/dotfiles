#!/bin/sh
# Register GNOME custom shortcuts, hide the dock and bind bare Super to Vicinae.
set -eu

SCHEMA=org.gnome.settings-daemon.plugins.media-keys
CUSTOM="$SCHEMA.custom-keybinding"
BASE="/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings"

paths="$(gsettings get "$SCHEMA" custom-keybindings | tr -d "[]'," | tr ' ' '\n' | grep -v '^$' || true)"

upsert() {
  name=$1 binding=$2 command=$3
  path=""
  for p in $paths; do
    cur_name="$(gsettings get "$CUSTOM:$p" name 2>/dev/null | tr -d "'" || true)"
    if [ "$cur_name" = "$name" ]; then
      path=$p
      break
    fi
  done

  if [ -z "$path" ]; then
    idx=0
    while :; do
      p="$BASE/custom${idx}/"
      if ! printf '%s\n' "$paths" | grep -Fxq "$p"; then
        path=$p
        break
      fi
      idx=$((idx + 1))
    done
    paths="${paths:+$paths
}$path"
  fi

  gsettings set "$CUSTOM:$path" name "$name"
  gsettings set "$CUSTOM:$path" binding "$binding"
  gsettings set "$CUSTOM:$path" command "$command"
}

upsert 'Terminal'   '<Control>twosuperior' 'gnome-terminal'
upsert 'Screenshot' '<Super><Shift>s'      'gnome-screenshot --interactive'
upsert 'Explorer'   '<Super>e'             'nautilus'

formatted="["
for p in $paths; do
  formatted="${formatted}'${p}', "
done
gsettings set "$SCHEMA" custom-keybindings "${formatted%, }]"

# Hide the Zorin dock while keeping the panel/clock.
python3 - <<'PY'
import json, subprocess
key = 'org.gnome.shell.extensions.zorin-taskbar'
raw = subprocess.check_output(['gsettings', 'get', key, 'panel-element-positions'], text=True).strip().strip("'")
data = json.loads(raw)
for elements in data.values():
    for element in elements:
        if element.get('element') == 'taskbar':
            element['visible'] = False
subprocess.check_call(['gsettings', 'set', key, 'panel-element-positions', json.dumps(data, separators=(',', ':'))])
PY

# Bare Super is Mutter's overlay-key; gsd cannot bind modifier-only shortcuts,
# so use the "Super Key" extension to run Vicinae on Super.
UUID=super-key@tommimon.github.com
gsettings set org.gnome.mutter overlay-key 'Super_L'
if [ ! -d "$HOME/.local/share/gnome-shell/extensions/$UUID" ]; then
  curl -fsSL 'https://extensions.gnome.org/download-extension/super-key@tommimon.github.com.shell-extension.zip?version_tag=75901' \
    -o /tmp/opencode/super-key.zip
  gnome-extensions install --force /tmp/opencode/super-key.zip
fi
mkdir -p "$HOME/.local/share/glib-2.0/schemas"
cp "$HOME/.local/share/gnome-shell/extensions/$UUID/schemas/org.gnome.shell.extensions.super-key.gschema.xml" \
   "$HOME/.local/share/glib-2.0/schemas/"
glib-compile-schemas "$HOME/.local/share/glib-2.0/schemas/"
gsettings set org.gnome.shell.extensions.super-key overlay-key-action 'vicinae'
python3 - "$UUID" <<'PY'
import ast, subprocess, sys
uuid = sys.argv[1]
cur = subprocess.check_output(['gsettings', 'get', 'org.gnome.shell', 'enabled-extensions'], text=True).strip()
items = ast.literal_eval(cur)
if uuid not in items:
    items.append(uuid)
    formatted = '[' + ', '.join("'" + i + "'" for i in items) + ']'
    subprocess.check_call(['gsettings', 'set', 'org.gnome.shell', 'enabled-extensions', formatted])
PY
