#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [[ -L "$HOME/.config" ]]; then
    echo "Migrate the existing ~/.config symlink before running bootstrap." >&2
    exit 1
fi

check_links() {
    if ! stow --simulate --no-folding --target="$HOME" "$@" .; then
        echo "Review the conflicts above. Back up and merge existing files before retrying. See README.md." >&2
        exit 1
    fi
}

case "${1:-}" in
    --check)
        command -v stow >/dev/null || { echo "Install GNU Stow with brew install stow." >&2; exit 1; }
        check_links --verbose
        exit 0
        ;;
    --all) brewfile=Brewfile ;;
    "") brewfile=Brewfile.core ;;
    *) echo "Usage: bash bootstrap.sh [--check|--all]" >&2; exit 2 ;;
esac

if ! command -v brew >/dev/null; then
    echo "Install Homebrew and activate it in this shell. See README.md." >&2
    exit 1
fi
if ! command -v stow >/dev/null; then
    brew install stow
fi
check_links
brew bundle install --file="$brewfile" --no-upgrade

ensure_checkout() {
    local repo=$1 destination=$2 marker=$3
    if [[ ! -e "$destination" && ! -L "$destination" ]]; then
        git clone --depth=1 "https://github.com/$repo.git" "$destination"
    fi
    if [[ ! -f "$destination/$marker" ]]; then
        echo "Incomplete installation at $destination. Check it before retrying." >&2
        exit 1
    fi
}

omz="$HOME/.oh-my-zsh"
ensure_checkout ohmyzsh/ohmyzsh "$omz" oh-my-zsh.sh
for repo in \
    Aloxaf/fzf-tab \
    thirteen37/fzf-brew \
    zsh-users/zsh-autosuggestions \
    zsh-users/zsh-syntax-highlighting
do
    name=${repo##*/}
    # Older installations may already have the plugin in the main plugin directory.
    if [[ -f "$omz/plugins/$name/$name.plugin.zsh" ]]; then
        continue
    fi
    ensure_checkout "$repo" "$omz/custom/plugins/$name" "$name.plugin.zsh"
done

plugins="$HOME/.tmux/plugins"
ensure_checkout tmux-plugins/tpm "$plugins/tpm" tpm
ensure_checkout christoomey/vim-tmux-navigator "$plugins/vim-tmux-navigator" vim-tmux-navigator.tmux

check_links
stow --no-folding --target="$HOME" .
echo "Open a new shell. See .config/nvim/README.md for language tools and Skim."
