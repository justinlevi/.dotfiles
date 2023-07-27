# Initial prompt format
PS1='\h:\W \u\$ '

# Full prompt command
PROMPT_COMMAND='update_terminal_cwd; PS1="\n${c_user}\u: ${c_path}\W${c_reset}$(node_prompt)${c_reset}$(git_prompt)$(virtualenv_info)\n${c_reset}$ "'

virtualenv_info() {
    # Show virtual environment info
    if [[ -n "$VIRTUAL_ENV" ]]; then
        # Strip path and just leave the env name
        venv_name=$(basename "$VIRTUAL_ENV")
        echo " ($venv_name)"
    fi
}

# For screencasts
# PROMPT_COMMAND='PS1="\n${c_user}\u: ${c_path}\W\n${c_reset}$ "'
