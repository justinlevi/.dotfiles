# Login environment for sh and bash. ~/.profile and ~/.bash_profile both link to this file.

# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:/Users/jwinter/.docker/bin"
# End of Docker Desktop section.

. "/Users/jwinter/.rover/env"
. "$HOME/.cargo/env"

# Vite+ bin (https://viteplus.dev)
. "/Users/jwinter/.config/vite-plus/env"


# Added by Antigravity CLI installer
export PATH="/Users/jwinter/.local/bin:$PATH"
