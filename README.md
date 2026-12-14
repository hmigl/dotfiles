# dotfiles

Personal configuration, managed with [GNU Stow](https://www.gnu.org/software/stow/).
Every top-level directory is a package whose layout mirrors `$HOME`.

## Packages

| Package     | Installs                                               |
|-------------|--------------------------------------------------------|
| `alacritty` | `~/.config/alacritty/alacritty.toml`                   |
| `awesome`   | `~/.config/awesome/` (`rc.lua`, `autorun.sh`)          |
| `ideavim`   | `~/.ideavimrc`                                         |
| `lf`        | `~/.config/lf/lfrc` (superseded by `yazi`)             |
| `nvim`      | `~/.config/nvim/`                                      |
| `scripts`   | `~/.local/bin/` helpers (battery, clock, memory, ...)  |
| `sxhkd`     | `~/.config/sxhkd/sxhkdrc`                              |
| `x`         | `~/.bashrc`, `~/.xinitrc`                              |
| `yazi`      | `~/.config/yazi/` (lf-style keymap)                    |
| `zathura`   | `~/.config/zathura/zathurarc`                          |
| `zsh`       | `~/.zshenv`, `~/.config/zsh/`                          |

## Install

Requires `stow` (`sudo pacman -S stow`). Clone to `~/code/dotfiles` or anywhere
else, then run `install.sh` from any directory:

```sh
./install.sh                 # install every package
./install.sh nvim yazi zsh   # install only these packages
./install.sh -n              # dry run: show what would change, touch nothing
./install.sh -n nvim         # dry run for one package
./install.sh -l              # list the available packages
./install.sh -h              # usage
```

An unknown package name is an error, so a typo never installs half of what
you asked for.

### What it does to existing files

Before stowing a package, the script clears the way and never deletes anything:

- A file already in `$HOME` that is not linked to this repo is moved to
  `<file>.bak-YYYY-MM-DD`.
- An absolute symlink into this repo is recreated as a relative one. Stow does
  not recognise absolute links as its own and would abort.
- A file or link that already points into this repo is left alone, so running
  the script again is safe.

With `-n`, packages that need a backup or relink are reported and their stow
simulation is skipped, since it would only show conflicts that the real run
resolves first.

To undo a package: `stow -t ~ -D <package>` from the repo root, then move the
`.bak-*` file back if there is one.

### Installing somewhere else

`TARGET` overrides the destination, which is handy for testing:

```sh
TARGET=/tmp/fakehome ./install.sh -n
```

## Manual use

The script is a thin wrapper, plain stow works too. Run it from the repo root
and pass `-t ~`: stow's default target is the parent of the repo, which is
`~/code` here, not `$HOME`.

```sh
stow -t ~ yazi          # link one package into $HOME
stow -t ~ -D yazi       # remove it
```
