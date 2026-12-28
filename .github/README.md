![HEADER](./.media/header.jpg)

# Dotfiles

Plain dotfiles managed with [yadm](https://yadm.io/), bootstrapped with apt + Flatpak (no Home Manager, no Nix).

## Install on a new machine

```bash
sudo apt install yadm
yadm clone --bootstrap git@github.com:Ni-g-3l/dotfiles.git
```

`bootstrap` adds the PPAs in `ppas.txt` (`ppa:mixxx/mixxx`, `ppa:zhangsongcui3371/fastfetch`) and Docker's official apt repo, then installs `packages.txt` and `flatpaks.txt`, then `extras.sh` installs the tools missing from Ubuntu apt (Zed via `zed.dev/install.sh`, Windscribe via its latest `.deb`, Vicinae, plus starship, lazygit, task, yazi, zellij). `keybindings.sh` hides the dock, auto-hides the top bar, binds `Super` to Vicinae and registers the shortcuts. To add a dependency or change a PPA address, edit the matching list and run `yadm bootstrap`.

## Gruvbox Dark terminal + icons

`terminal-theme.sh` applies the [Gruvbox Dark](https://terminalcolors.com/themes/gruvbox/dark/) palette to GNOME Terminal (`#282828` background, `#ebdbb2` foreground, 16-color palette), installs `gruvbox-dark-icons-gtk`, Adwaita cursor, JetBrains Mono / Sans fonts and the Gruvbox wallpaper, and builds [Gruvbox GTK/Shell theme](https://github.com/Fausto-Korpsvart/Gruvbox-GTK-Theme) with `soft`, 2px `outline` and `macos` window buttons (`Gruvbox-Dark-Soft`, `--libadwaita`). Requires `sassc` and `gtk2-engines-murrine` from `packages.txt`.

## Clean removal

```bash
~/.config/yadm/unbootstrap        # asks for confirmation
~/.config/yadm/unbootstrap --yes
```

Removes everything bootstrap installed (apt packages, PPAs, Flatpaks, extras binaries, Windscribe). Keeps yadm, yadm-managed dotfiles and Flatpak app data.

## Update existing machine

```bash
yadm pull
yadm bootstrap      # or ~/.config/yadm/update.sh for apt/flatpak upgrades
```

## Included configs

* bash (`.bashrc`, `.profile`)
* bottom, micro, nix, starship, zed, zellij
* nvim (`.config/nvim/init.vim`)
* `.gitconfig`
