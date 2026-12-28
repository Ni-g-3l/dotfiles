![HEADER](./.media/header.jpg)

# Dotfiles

Plain dotfiles managed with [yadm](https://yadm.io/), bootstrapped with apt + Flatpak (no Home Manager, no Nix).

## Install on a new machine

```bash
sudo apt install yadm
yadm clone --bootstrap git@github.com:Ni-g-3l/dotfiles.git
```

`bootstrap` adds the PPAs in `ppas.txt` (`ppa:mixxx/mixxx`) and Docker's official apt repo, then installs `packages.txt` and `flatpaks.txt`, then `extras.sh` installs the CLI tools missing from Ubuntu apt (Zed via `zed.dev/install.sh`, plus starship, lazygit, task, yazi, zellij, rio). To add a dependency or change a PPA address, edit the matching list and run `yadm bootstrap`.

## NothingOS GNOME theme

A Nothing OS look (black/white + `#d71921` red) is tracked directly in this repo: GTK3/Shell themes in `~/.themes/NothingOS-*`, GTK4/libadwaita + GTK3 color overrides in `~/.config/gtk-{3,4}.0/gtk.css`, and wallpapers in `~/Pictures/NothingOS`. `install-theme.sh` applies them with `Papirus-Dark` icons and Inter/Space Grotesk fonts (installed from `packages.txt`); previous settings are saved to `~/.local/state/nothing-gnome-prev` and restored by `unbootstrap`.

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
* NothingOS GNOME theme (`.themes/NothingOS-GTK`, `.themes/NothingOS-Shell`, `~/Pictures/NothingOS`)
* `.gitconfig`
