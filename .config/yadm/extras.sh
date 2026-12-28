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

if ! need zellij || ! need rio; then
  cargo install --locked zellij rioterm
fi

# Quickshell >= 0.3 needs Qt >= 6.6; Ubuntu 24.04 ships Qt 6.4, so use the
# self-contained AppImage (bundles Qt, no FUSE or Nix needed).
if ! need quickshell; then
  url="$(curl -fsSL https://api.github.com/repos/pkgforge-dev/Quickshell-AppImage/releases/latest \
    | python3 -c 'import json,sys; print(next(a["browser_download_url"] for a in json.load(sys.stdin)["assets"] if a["name"].endswith(".AppImage") and ("x86_64" in a["name"] or "amd64" in a["name"])))')"
  curl -fL "$url" -o "$HOME/.local/bin/quickshell"
  chmod +x "$HOME/.local/bin/quickshell"
fi
