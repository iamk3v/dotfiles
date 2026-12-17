eval(File.read(File.join(__dir__, "Brewfile.core")))

tap "nikitabobko/tap"
tap "theboredteam/boring-notch"

# Command-line utilities
brew "ack"
brew "btop"
brew "htop"
brew "jq"
brew "mole"
brew "sevenzip"
brew "tree"
brew "wget"

# Development
brew "gcc"
brew "luajit"
brew "luarocks"
brew "opencode"
brew "openjdk"
brew "tree-sitter"
cask "codex" # CLI
# Codex desktop ships as ChatGPT.app.
cask "chatgpt" unless File.directory?("/Applications/ChatGPT.app") && !(HOMEBREW_PREFIX/"Caskroom/chatgpt").directory?
cask "sf-symbols"
cask "utm"

# Media and documents
brew "ffmpeg"
brew "ffmpegthumbnailer"
brew "imagemagick"
brew "ocrmypdf"
brew "poppler"
brew "yt-dlp"
cask "mactex-no-gui"
cask "skim"

# Terminals and fonts
cask "ghostty"
cask "kitty"
cask "font-hack-nerd-font"
cask "font-jetbrains-mono-nerd-font"
cask "font-symbols-only-nerd-font"

# Desktop
cask "aerospace"
cask "boring-notch"
cask "figma"
cask "grandperspective"
cask "jordanbaird-ice@beta"
cask "macpacker"
cask "obsidian"
cask "pearcleaner"
cask "vorssaint"

# Keep existing standalone apps. On a fresh Mac, install them through Homebrew.
%w[iina keka raycast shottr spotify].each do |name|
  app = name == "iina" ? "IINA" : name.capitalize
  next if File.directory?("/Applications/#{app}.app") && !(HOMEBREW_PREFIX/"Caskroom"/name).directory?

  cask name
end

# Browsers
cask "brave-browser"
cask "firefox"
cask "ladybird"
cask "orion"
cask "tor-browser"
cask "zen"

# Security and communication
cask "bitwarden"
cask "blockblock"
cask "ente-auth"
cask "knockknock"
cask "lulu"
cask "protonvpn"
cask "signal"
