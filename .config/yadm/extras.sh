#!/usr/bin/env bash
# Tools not packaged in Ubuntu apt, installed via their official installers.
set -euo pipefail

need() { command -v "$1" >/dev/null 2>&1; }
mkdir -p "$HOME/.local/bin"

if ! need starship; then
  curl -sSf https://starship.rs/install.sh | sh -s -- -y -b "$HOME/.local/bin"
fi

if ! need lazygit; then
  curl -fsSL https://raw.githubusercontent.com/jesseduffield/lazygit/HEAD/install.sh | sh
fi

if ! need task; then
  sh -c "$(curl --location https://taskfile.dev/install.sh)" -- -d -b "$HOME/.local/bin"
fi

if ! need zed; then
  curl -f https://zed.dev/install.sh | sh
fi

if ! need yazi; then
  curl -fsSL https://yazi-rs.github.io/builds/yazi-keyring.gpg | sudo tee /usr/share/keyrings/yazi-keyring.gpg >/dev/null
  echo 'deb [signed-by=/usr/share/keyrings/yazi-keyring.gpg] https://yazi-rs.github.io/builds/ stable main' | sudo tee /etc/apt/sources.list.d/yazi.list >/dev/null
  sudo apt-get update
  sudo apt-get install -y yazi
fi

if ! need cargo; then
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
  . "$HOME/.cargo/env"
fi

if ! need zellij; then
  cargo install --locked zellij
fi

if ! need vicinae; then
  curl -fsSL https://vicinae.com/install | bash -s -- --prefix "$HOME/.local"
fi

if ! need windscribe; then
  arch="$(dpkg --print-architecture)"
  deb="$(curl -fsSL https://api.github.com/repos/Windscribe/Desktop-App/releases/latest \
    | ARCH="$arch" python3 -c 'import json,os,sys; a=json.load(sys.stdin)["assets"]; print(next(x["browser_download_url"] for x in a if x["name"].startswith("windscribe_") and ("_"+os.environ["ARCH"]+".deb") in x["name"] and "cli" not in x["name"]))')"
  curl -fL "$deb" -o /tmp/opencode/windscribe.deb
  sudo apt-get install -y /tmp/opencode/windscribe.deb
  rm -f /tmp/opencode/windscribe.deb
fi
