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
# nixpkgs build (Nix is already installed for the Smode GLU paths).
if ! need quickshell; then
  if ! need nix; then
    curl -L https://nixos.org/nix/install | sh -s -- --daemon --yes
    . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
  fi
  nix-channel --update nixpkgs
  nix-env -iA nixpkgs.quickshell
fi
