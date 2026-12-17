export EDITOR=nvim
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="marius"

# Keep each directory in PATH once.
typeset -U path PATH
export GOPATH="$HOME/go"
export GOBIN="$GOPATH/bin"
path+=("$GOBIN")

# Oh My Zsh loads fzf's completion and key bindings.
export FZF_DEFAULT_COMMAND='fd -H --type f --exclude .git'
plugins=(
    git
    extract
    fzf
    fzf-brew
    fzf-tab
    zsh-autosuggestions
    zsh-syntax-highlighting
)
source "$ZSH/oh-my-zsh.sh"

eval "$(zoxide init --cmd cd zsh)"

if [[ $TERM == xterm-kitty ]]; then
    alias ssh="kitty +kitten ssh"
fi

if [[ -f "$HOME/.zsh_aliases" ]]; then
    source "$HOME/.zsh_aliases"
fi

# Machine-specific settings
if [[ -f "$HOME/.zshrc.local" ]]; then
    source "$HOME/.zshrc.local"
fi
