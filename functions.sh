# Start ssh-agent if not already running.
# macOS terminals normally inherit SSH_AUTH_SOCK from launchd, so this only
# applies to sessions without one (for example over SSH).
if [ -z "$SSH_AUTH_SOCK" ]; then
    # Check for existing socket in /tmp
    SOCKET=/tmp/ssh-agent-$USER
    if ! [[ -S $SOCKET ]]; then
        # Start new agent if no socket exists
        eval $(ssh-agent -s -a $SOCKET)
    else
        # Use existing socket
        export SSH_AUTH_SOCK=$SOCKET
    fi
fi
