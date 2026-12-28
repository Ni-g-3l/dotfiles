# ~/.bashrc: interactive shell setup (managed by yadm)
[[ $- == *i* ]] || return

HISTFILESIZE=100000
HISTSIZE=10000
shopt -s histappend
shopt -s extglob
shopt -s globstar
shopt -s checkjobs

export EDITOR=micro
export CARGO_HOME="$HOME/.cargo"
export RUSTUP_HOME="$HOME/.rustup"
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

# Smode needs FFmpeg 8 headers built for this host's glibc plus pinned Nix GLU.
# shortcut: /nix/store GLU paths stay pinned for Smode builds, replace with distro GLU/FFmpeg when the build moves off Nix.
export SMODE_LIBS="$HOME/.local/ffmpeg8/lib:/nix/store/86z8bc30bmjv47dz2hddlazs7sm4p79g-glu-9.0.3/lib"
export LIBRARY_PATH="$SMODE_LIBS"
export LD_LIBRARY_PATH="$SMODE_LIBS"
export CMAKE_BUILD_RPATH="$SMODE_LIBS"
export CPLUS_INCLUDE_PATH="/nix/store/4hkzwvb1rw92z0xsf5gyl84myrby7s8g-glu-9.0.3-dev/include"
export CMAKE_PREFIX_PATH="/usr"

alias -- ..='cd ..'
alias -- ...='cd ../..'
alias -- ....='cd ../../..'
alias -- bambu-studio='flatpak run --branch=stable com.bambulab.BambuStudio'
alias -- bitwarden='flatpak run --branch=stable com.bitwarden.desktop'
alias -- blender='flatpak run --branch=stable org.blender.Blender'
alias -- c.=cargo
alias -- darktable='flatpak run --branch=stable org.darktable.Darktable'
alias -- discord='flatpak run --branch=stable com.discordapp.Discord'
alias -- e.='$EDITOR'
alias -- f.=yazi
alias -- freecad='flatpak run --branch=stable org.freecad.FreeCAD'
alias -- g.=git
alias -- gimp='flatpak run --branch=stable org.gimp.GIMP'
alias -- l='eza --icons'
alias -- la='eza -a --icons'
alias -- lg.=lazygit
alias -- ll='eza -la --icons --git'
alias -- r.=rustc
alias -- s.='source ~/.bashrc'
alias -- spotify='flatpak run --branch=stable com.spotify.Client'
alias -- t.=task
alias -- u.='$HOME/.config/yadm/update.sh'

if [[ ! -v BASH_COMPLETION_VERSINFO ]] && [ -f /etc/bash_completion ]; then
  . /etc/bash_completion
fi

if [ -f /usr/share/doc/fzf/examples/key-bindings.bash ]; then
  . /usr/share/doc/fzf/examples/key-bindings.bash
fi
if [ -f /usr/share/bash-completion/completions/fzf ]; then
  . /usr/share/bash-completion/completions/fzf
fi

if command -v zoxide >/dev/null; then
  eval "$(zoxide init bash)"
  alias -- cd=z
fi

if command -v zellij >/dev/null; then
  eval "$(zellij setup --generate-auto-start bash)"
fi

if [[ "$TERM" != "dumb" && "$TERM" != "linux" ]] && command -v starship >/dev/null; then
  eval "$(starship init bash --print-full-init)"
fi

[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

export PNPM_HOME="$HOME/.local/share/pnpm"
case ":$PATH:" in
  ":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
