
# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/Users/tylerarciniaga/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/Users/tylerarciniaga/anaconda3/etc/profile.d/conda.sh" ]; then
        . "/Users/tylerarciniaga/anaconda3/etc/profile.d/conda.sh"
    else
        export PATH="/Users/tylerarciniaga/anaconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

. "/Users/tylerarciniaga/.deno/env"

export PATH="$PATH:$(go env GOPATH)/bin"
export PATH="/opt/homebrew/bin:$PATH"

# Eval
eval "$(/opt/homebrew/bin/brew shellenv)"
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
eval "$(rbenv init - zsh)"

# Aliases
alias cfd='caffeinate -d'
alias gs='git status'
export PATH="$HOME/.local/bin:$PATH"

if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi
