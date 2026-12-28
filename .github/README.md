![HEADER](./.media/header.jpg)

# Dotfiles

Plain dotfiles managed with [yadm](https://yadm.io/), bootstrapped with apt + Flatpak (no Nix / Home Manager).

## Install on a new machine

```bash
sudo apt install yadm
yadm clone --bootstrap git@github.com:Ni-g-3l/dotfiles.git
```

`bootstrap` adds the PPAs in `ppas.txt` (default: `ppa:mixxx/mixxx`), then installs everything in `packages.txt`, `flatpaks.txt` and the few CLI tools in `extras.sh` that aren't in Ubuntu apt. To add a dependency or change a PPA address, edit the matching list and run `yadm bootstrap`.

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
