# macOS dotfiles

For Apple Silicon Macs running macOS 15 or later.

Install the Xcode command line tools with `xcode-select --install`, then install
[Homebrew](https://brew.sh/). Activate Homebrew in the current terminal with
the first command below. Skip the installer step that appends to `~/.zprofile`
because this repo supplies that file.

```sh
eval "$(/opt/homebrew/bin/brew shellenv)"
git clone https://github.com/iamk3v/dotfiles.git ~/git/dotfiles
cd ~/git/dotfiles
bash bootstrap.sh
```

Open a new shell after setup. Bootstrap expects a real directory at
`~/.config` or creates one if missing. It stops if that path is a symlink.

| Command | What it does |
| --- | --- |
| `bash bootstrap.sh` | Installs [core tools](Brewfile.core) for the terminal, Git, Neovim and development, sets up Oh My Zsh and tmux plugins, then links the dotfiles and custom theme. |
| `bash bootstrap.sh --all` | Includes the core tools plus the [full setup](Brewfile), including Mole, Codex CLI, Codex desktop (ChatGPT.app), Ladybird, fonts and MacTeX. |
| `bash bootstrap.sh --check` | Runs a Stow dry run using the installed GNU Stow. It previews links and conflicts without installing packages or changing files. |

Follow the [Neovim setup](.config/nvim/README.md) for parsers, linters and Skim.

## Git and GitHub

On a new Mac, replace the placeholders with your commit name and email,
then sign in to GitHub over HTTPS.

```sh
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
gh auth login --hostname github.com --git-protocol https
gh auth setup-git --hostname github.com
gh auth status
```

Keep your Git identity and credentials outside the repo.

## Existing files

Bootstrap installs GNU Stow if needed and checks for conflicts before installing
the rest of the packages. If it stops on an existing `~/.zprofile`, compare it
with the repo copy from `~/git/dotfiles`.

```sh
diff -u ~/.zprofile .zprofile
```

If the existing file only activates Homebrew, move it aside with
`mv -i ~/.zprofile ~/.zprofile.before-dotfiles` and rerun bootstrap.
If it contains other settings, back them up and merge them first. Keep
private interactive shell settings in `~/.zshrc.local` on that Mac.

## Homebrew packages

Use `bash bootstrap.sh --all` directly for a full setup. Both install commands
pass `--no-upgrade` to Homebrew. The full setup keeps standalone copies of ChatGPT, IINA,
Keka, Raycast, Shottr and Spotify in `/Applications` and installs missing ones.

To check for missing packages without installing them, run the command for
your setup from the repo root.

```sh
brew bundle check --file=Brewfile.core --no-upgrade --verbose
brew bundle check --file=Brewfile --no-upgrade --verbose
```

Add shared tools to `Brewfile.core` and full-setup extras to `Brewfile`.

## Editing and adding files

Existing links work from either path. For example, editing `~/.config/nvim/init.lua`
updates the file in this repo immediately. A new file created directly in
`~/.config` stays on this Mac.

To share a new Neovim plugin config across Macs, create it in the repo and save it.

```sh
cd ~/git/dotfiles
nvim .config/nvim/lua/plugins/example.lua
bash bootstrap.sh --check
```

Look for a `LINK` line for the new file. If the only output is a simulation
notice, there are no pending link changes. If Stow reports a conflict, back up
and merge the existing file before continuing.

Run this from the repo root to create the links, then commit and push the new
file to share it with other Macs.

```sh
stow --no-folding --target="$HOME" .
```

After pulling new files on another Mac, run the same preview and link commands.
To manage another app, allow its directory in both `.gitignore` and
`.stow-local-ignore`. Keep credentials and generated state outside the repo.
