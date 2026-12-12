#!/usr/bin/env bash
# Set up a new Mac from this repo. Safe to re-run: each step checks before it acts.
#
#   git clone git@github.com:justinlevi/.dotfiles.git ~/.dotfiles
#   ~/.dotfiles/install.sh
set -euo pipefail

DOTFILES="$HOME/.dotfiles"

# 1. Xcode command line tools (git, compilers)
if ! xcode-select -p >/dev/null 2>&1; then
  xcode-select --install
  echo "Finish the Xcode command line tools install, then run this script again."
  exit 0
fi

# 2. Homebrew
if [ ! -x /opt/homebrew/bin/brew ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

# 3. Packages. Regenerate the list on the current machine with:
#    brew bundle dump --file ~/.dotfiles/Brewfile --force --tap --formula --cask --no-describe
brew bundle --file "$DOTFILES/Brewfile"

# 4. oh-my-zsh and the one plugin that does not ship with it
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
  git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi

# 5. Symlinks. Anything already in the way is kept as <name>.pre-dotfiles.
link() {
  local src="$DOTFILES/$1" dest="$2"
  if [ "$(readlink "$dest" 2>/dev/null)" = "$src" ]; then
    return
  fi
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mv "$dest" "$dest.pre-dotfiles"
    echo "Kept existing $dest as $dest.pre-dotfiles"
  fi
  mkdir -p "$(dirname "$dest")"
  ln -s "$src" "$dest"
  echo "Linked $dest"
}

link .zshrc            "$HOME/.zshrc"
link .zshenv           "$HOME/.zshenv"
link .zprofile         "$HOME/.zprofile"
link .profile          "$HOME/.profile"
link .profile          "$HOME/.bash_profile"
link .gitconfig        "$HOME/.gitconfig"
link .gitignore_global "$HOME/.gitignore_global"
link .inputrc          "$HOME/.inputrc"
link zsh/custom-robbyrussell.zsh-theme "$ZSH_CUSTOM/themes/custom-robbyrussell.zsh-theme"

# 6. Files that are deliberately not in the repo
if [ ! -e "$DOTFILES/env.private.sh" ]; then
  touch "$DOTFILES/env.private.sh"
  chmod 600 "$DOTFILES/env.private.sh"
  echo "Created an empty env.private.sh; put private environment variables there."
fi
if [ ! -e "$HOME/.gitconfig.local" ]; then
  printf '# Machine-specific git settings, for example:\n# [core]\n#\tsshCommand = ssh -i ~/.ssh/<key> -o IdentitiesOnly=yes\n' > "$HOME/.gitconfig.local"
  echo "Created ~/.gitconfig.local for machine-specific git settings."
fi

# 7. Node through nvm. env.sh loads nvm from ~/.nvm/nvm.sh and puts the default
#    version on PATH, so the default alias must be a concrete version number.
export NVM_DIR="$HOME/.nvm"
mkdir -p "$NVM_DIR"
if [ ! -e "$NVM_DIR/nvm.sh" ]; then
  ln -s "$(brew --prefix nvm)/libexec/nvm.sh" "$NVM_DIR/nvm.sh"
fi
if [ ! -s "$NVM_DIR/alias/default" ]; then
  (
    set +eu
    # shellcheck disable=SC1091
    . "$NVM_DIR/nvm.sh"
    nvm install --lts
    nvm alias default "$(nvm version 'lts/*')"
  )
fi

echo
echo "Done. Open a new terminal to pick everything up."
echo "Optional: macOS preferences are in $DOTFILES/osx/defaults.sh (review it before running; it needs sudo)."
