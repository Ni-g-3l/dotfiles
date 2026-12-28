![HEADER](./.media/header.jpg)

# Dotfiles

Plain dotfiles managed with [yadm](https://yadm.io/), bootstrapped with apt + Flatpak (no Home Manager, no Nix).

## Install on a new machine

```bash
sudo apt install yadm
yadm clone --bootstrap git@github.com:Ni-g-3l/dotfiles.git
```

`bootstrap` adds the PPAs in `ppas.txt` (`ppa:mixxx/mixxx`) and Docker's official apt repo, then installs `packages.txt` and `flatpaks.txt`, then `extras.sh` installs the CLI tools missing from Ubuntu apt (Zed via `zed.dev/install.sh`, plus starship, lazygit, task, yazi, zellij, rio). To add a dependency or change a PPA address, edit the matching list and run `yadm bootstrap`.

## Agata GTK theme

`install-theme.sh` installs the [Agata GTK theme](https://github.com/deividsonorio/agata-gtk-theme) in **Gruvbox Dark** (`--libadwaita`) via its upstream installer and enables the `user-theme` extension. Previous gsettings are saved to `~/.local/state/agata-theme-prev` and restored by `unbootstrap`.

## Clean removal

```bash
~/.config/yadm/unbootstrap        # asks for confirmation
~/.config/yadm/unbootstrap --yes
```

Removes everything bootstrap installed (apt packages, PPAs, Flatpaks, extras binaries). Keeps yadm, Nix (for the Smode GLU paths), yadm-managed dotfiles, Flatpak app data, and the GDM Wayland setting.

## Update existing machine

```bash
yadm pull
yadm bootstrap      # or ~/.config/yadm/update.sh for apt/flatpak upgrades
```

## Included configs

* bash (`.bashrc`, `.profile`)
* bottom, micro, nix, rio, starship, zed, zellij
* nvim (`.config/nvim/init.vim`)
* `.gitconfig`
