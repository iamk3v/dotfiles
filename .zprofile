# Homebrew on Apple Silicon or Intel
if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
fi

toolbox="$HOME/Library/Application Support/JetBrains/Toolbox/scripts"
if [[ -d "$toolbox" ]]; then
    path+=("$toolbox")
fi
unset toolbox
