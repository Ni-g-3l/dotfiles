![HEADER](./.media/header.jpg)

# Dotfiles

Plain dotfiles managed with [yadm](https://yadm.io/), bootstrapped with apt + Flatpak (no Home Manager).

## Install on a new machine

```bash
sudo apt install yadm
yadm clone --bootstrap git@github.com:Ni-g-3l/dotfiles.git
```

`bootstrap` adds the PPAs in `ppas.txt` (`ppa:mixxx/mixxx`, `ppa:cppiber/hyprland`) and Docker's official apt repo, then installs `packages.txt` and `flatpaks.txt`; then `extras.sh` installs the tools missing from Ubuntu apt (Zed via `zed.dev/install.sh`, Quickshell via a self-contained AppImage, plus the CLI extras) before `install-nought.sh`. No Nix is required by the bootstrap. To add a dependency or change a PPA address, edit the matching list and run `yadm bootstrap`.

## Try Nought (Hyprland + Quickshell)

`install-nought.sh` clones [Nought](https://github.com/0xbbuddha/Nought) into `~/hypr_nothing`, copies only its `hypr/`, `quickshell/nothing/`, `theme/` and `scripts/` into `~/.config` (backing up anything already there on first install), and registers a "Nothing" Wayland session for GDM. Your yadm-managed configs are never replaced. Log out and pick **Nothing** in GDM's session menu; GNOME stays the default session.

## Clean removal

```bash
~/.config/yadm/unbootstrap        # asks for confirmation
~/.config/yadm/unbootstrap --yes
```

Removes everything bootstrap installed (apt packages, PPAs, Flatpaks, extras binaries, Quickshell and the Nought trial). Keeps yadm, Nix (for the Smode GLU paths), yadm-managed dotfiles and Flatpak app data.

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
