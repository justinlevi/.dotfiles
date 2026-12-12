# OPENSPEC:START
# OpenSpec shell completions configuration
fpath=("/Users/jwinter/.oh-my-zsh/custom/completions" $fpath)
# compinit is run once by oh-my-zsh (zsh/config.sh); a second run here cost ~300ms per shell.
# OPENSPEC:END

# Load files
. ~/.dotfiles/functions.sh
. ~/.dotfiles/env.sh
. ~/.dotfiles/env.private.sh
. ~/.dotfiles/zsh/config.sh
. ~/.dotfiles/aliases.sh
. ~/.dotfiles/completions.sh