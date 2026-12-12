# Add bin to PATH
export PATH="/usr/local/bin:$PATH"

# Homebrew
export PATH="/opt/homebrew/bin:$PATH"

# Load NVM as the canonical Node toolchain.
# Put the default NVM node on PATH before sourcing nvm.sh so nvm does not
# resolve Homebrew Node as "system" during shell startup.
export NVM_DIR="$HOME/.nvm"
if [ -s "$NVM_DIR/alias/default" ]; then
  _nvm_default="$(cat "$NVM_DIR/alias/default" 2>/dev/null)"
  case "$_nvm_default" in
    v*) _nvm_default_dir="$_nvm_default" ;;
    *)  _nvm_default_dir="v$_nvm_default" ;;
  esac
  if [ -d "$NVM_DIR/versions/node/$_nvm_default_dir/bin" ]; then
    export NVM_BIN="$NVM_DIR/versions/node/$_nvm_default_dir/bin"
    export PATH="$NVM_BIN:$PATH"
  fi
  unset _nvm_default _nvm_default_dir
fi
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh" --no-use

# Turn command line colors on
export CLICOLOR=1

# Set ls command colors
export LSCOLORS=GxFxCxDxBxegedabagaced

# Set VSCode as editor
export EDITOR='code -w'

# Stop Git from asking for merge messages
export GIT_MERGE_AUTOEDIT=no

# Increase history size
export HISTSIZE=100000

# pip should only run if there is a virtualenv currently activated
export PIP_REQUIRE_VIRTUALENV=false

# Set architecture flags
export ARCHFLAGS="-arch arm64"

# Rover
export PATH="/Users/jwinter/.rover/bin:$PATH"

# Docker
export PATH="/Users/jwinter/.docker/bin:$PATH"

export DISABLE_TELEMETRY=true

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/opt/homebrew/Caskroom/miniconda/base/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/homebrew/Caskroom/miniconda/base/etc/profile.d/conda.sh" ]; then
        . "/opt/homebrew/Caskroom/miniconda/base/etc/profile.d/conda.sh"
    else
        export PATH="/opt/homebrew/Caskroom/miniconda/base/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

export PATH="/Users/jwinter/.local/bin:$PATH"

export PATH="$HOME/bin:$PATH"

# pnpm
export PNPM_HOME="/Users/jwinter/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end


# Go
export GOPATH="${HOME}/go"
export PATH="$GOPATH/bin:$PATH"

# Bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# opencode
export PATH="$HOME/.opencode/bin:$PATH"

# Vite+ bin (https://viteplus.dev)
[ -s "$HOME/.config/vite-plus/env" ] && . "$HOME/.config/vite-plus/env"

# Keep NVM first after later PATH edits.
if [ -n "${NVM_BIN:-}" ]; then
  PATH="${PATH//$NVM_BIN:/}"
  PATH="${PATH//:$NVM_BIN/}"
  export PATH="$NVM_BIN:$PATH"
fi
