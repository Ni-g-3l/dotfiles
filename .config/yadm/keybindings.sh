#!/usr/bin/env bash
# Register GNOME custom shortcuts without clobbering existing ones.
set -euo pipefail

SCHEMA=org.gnome.settings-daemon.plugins.media-keys
CUSTOM="$SCHEMA.custom-keybinding"
BASE="/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings"

mapfile -t paths < <(gsettings get "$SCHEMA" custom-keybindings | tr -d "[]'," | tr ' ' '\n' | grep -v '^$')

upsert() {
  local name="$1" binding="$2" command="$3"
  local path="" p cur_name idx

  for p in "${paths[@]}"; do
    cur_name="$(gsettings get "$CUSTOM:$p" name 2>/dev/null | tr -d "'" || true)"
    if [[ "$cur_name" == "$name" || ( "$name" == "Terminal" && "$cur_name" == "Rio Term" ) ]]; then
      path="$p"
      break
    fi
  done

  if [ -z "$path" ]; then
    idx=0
    while true; do
      p="$BASE/custom${idx}/"
      if [[ " ${paths[*]} " != *" $p "* ]]; then
        path="$p"
        break
      fi
      idx=$((idx + 1))
    done
    paths+=("$path")
  fi

  gsettings set "$CUSTOM:$path" name "$name"
  gsettings set "$CUSTOM:$path" binding "$binding"
  gsettings set "$CUSTOM:$path" command "$command"
}

upsert 'Terminal'   '<Control>twosuperior' 'gnome-terminal'
upsert 'Screenshot' '<Super>s'             'gnome-screenshot --interactive'
upsert 'Explorer'   '<Super>e'             'nautilus'

formatted="["
for p in "${paths[@]}"; do
  formatted+="'$p', "
done
gsettings set "$SCHEMA" custom-keybindings "${formatted%, }]"
