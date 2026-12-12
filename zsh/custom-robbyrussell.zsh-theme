PROMPT="%(?:%{$fg_bold[green]%}➜ :%{$fg_bold[red]%}➜ )"
PROMPT+=' %{$fg[cyan]%}%c%{$reset_color%} $(git_prompt_info)'

ZSH_THEME_GIT_PROMPT_PREFIX="%{$fg_bold[blue]%}git:(%{$fg[red]%}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%{$reset_color%} "
ZSH_THEME_GIT_PROMPT_DIRTY="%{$fg[blue]%})%{$fg[yellow]%}✗"
ZSH_THEME_GIT_PROMPT_CLEAN="%{$fg[blue]%})"


# Function to get virtual environment info
virtualenv_info() {
    # For traditional virtual environments
    if [[ -n "$VIRTUAL_ENV" ]]; then
        # Virtual environment name
        venv_name=$(basename "$VIRTUAL_ENV")
        echo -n " ($venv_name"

        # Python version
        python_version=$(python3 -V 2>&1 | cut -d' ' -f2)
        echo -n "|$python_version"

        # Close bracket
        echo -n ")"
    # For virtual environments activated via Poetry
    elif [[ -n "$POETRY_ACTIVE" ]]; then
        # Virtual environment name (assuming in-project virtual environment)
        venv_name=$(basename "$(poetry env info --path)")
        echo -n " ($venv_name"

        # Python version
        python_version=$(python3 -V 2>&1 | cut -d' ' -f2)
        echo -n "|$python_version"

        # Close bracket
        echo -n ")"
    fi
}

# Customize the prompt
PROMPT='%{$fg_bold[green]%}$(virtualenv_info)%{$fg_bold[green]%}%p %{$fg[cyan]%}%c %{$fg_bold[blue]%}$(git_prompt_info)%{$fg_bold[blue]%}%{$reset_color%} 🚀 '