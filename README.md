# .dotfiles

My shell and git configuration for macOS (zsh, oh-my-zsh, Homebrew).

## Setup on a new machine

```bash
git clone git@github.com:justinlevi/.dotfiles.git ~/.dotfiles
~/.dotfiles/install.sh
```

`install.sh` installs Homebrew and everything in `Brewfile`, sets up oh-my-zsh,
links the files below into the home folder, and installs Node through nvm. It is
safe to re-run; anything already in the way of a link is kept as `<name>.pre-dotfiles`.

## What is linked where

| Home folder | Repo file | Read by |
|---|---|---|
| `~/.zshenv` | `.zshenv` | every zsh, including non-interactive ones |
| `~/.zprofile` | `.zprofile` | zsh login shells |
| `~/.zshrc` | `.zshrc` | interactive zsh |
| `~/.profile`, `~/.bash_profile` | `.profile` | sh and bash login shells |
| `~/.gitconfig` | `.gitconfig` | git |
| `~/.gitignore_global` | `.gitignore_global` | git, through `core.excludesfile` |
| `~/.inputrc` | `.inputrc` | readline programs (psql, python, bash) |
| `~/.oh-my-zsh/custom/themes/custom-robbyrussell.zsh-theme` | `zsh/custom-robbyrussell.zsh-theme` | oh-my-zsh |

`.zshrc` only sources the other files, in this order:

1. `functions.sh`: ssh-agent fallback
2. `env.sh`: PATH and environment variables
3. `env.private.sh`: private environment variables (not in the repo)
4. `zsh/config.sh`: oh-my-zsh, theme and plugins
5. `aliases.sh`
6. `completions.sh`

Put new shell configuration in those files, not in `.zshrc`.

## Not in the repo

- `env.private.sh`: private environment variables. Ignored by git.
- `~/.gitconfig.local`: machine-specific git settings such as which SSH key to use.
  `.gitconfig` includes it.

## Other

- `Brewfile`: the taps, formulae and casks installed on request. Regenerate with
  `brew bundle dump --file ~/.dotfiles/Brewfile --force --tap --formula --cask --no-describe`.
- `osx/defaults.sh`: macOS preference tweaks. Old; review before running. Needs sudo.
