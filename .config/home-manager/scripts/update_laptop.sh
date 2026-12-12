#!/usr/bin/env bash
# Full laptop update: apt packages, flake inputs, and Home Manager.
set -euo pipefail
trap 'echo "Update failed at line $LINENO" >&2' ERR

# Apt updates (formerly the `u.` shell alias)
sudo apt-get update
sudo apt-get upgrade -y
sudo apt-get dist-upgrade -y

# Refresh flake inputs (nixpkgs + home-manager + zen-browser)
cd "$HOME/.config/home-manager"
nix flake update

# Apply using the flake so the refreshed lockfile is actually used
home-manager switch --flake "$HOME/.config/home-manager#nig3l"
