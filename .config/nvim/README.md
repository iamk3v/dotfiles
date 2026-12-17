# Neovim on macOS

Tested with Neovim 0.13 on macOS. See the [changelog](CHANGELOG.md) for new shortcuts.

Both [bootstrap modes](../../README.md) install the [core tools](../../Brewfile.core).
After either install, skip to **First launch**.

## Manual setup

With Homebrew installed, run `xcode-select --install` if
you don't already have Apple's command-line tools, then install the tools
used by this config.

```sh
brew install stow git neovim tree-sitter-cli node go python ripgrep fd luacheck
```

From the repo root, preview which files Stow would link and check for conflicts
without changing anything (equivalent to `bash bootstrap.sh --check`).

```sh
cd ~/git/dotfiles
stow --simulate --verbose --no-folding --target="$HOME" .
```

Once any conflicts are resolved, run this to link individual files from the
whole repo into your home directory while keeping directories like `~/.config` local.

```sh
stow --no-folding --target="$HOME" .
```

## First launch

```sh
nvim ~/.config/nvim/init.lua
```

On first launch, Lazy downloads the plugins. Opening a file starts the
configured LSP installs. Check their progress with `:Mason`, then install
the linters and parsers you use:

```vim
:MasonInstall ruff mypy yamllint cpplint
:TSInstall bash c cpp css go html javascript json latex lua markdown python tsx typescript yaml
```

Reopen files after installing parsers. For HTML with inline scripts and styles,
install all three parsers: `html`, `javascript`, and `css`. Use
`:checkhealth vim.lsp` from a code buffer to see whether its server attached.
Lua linting uses Homebrew's Luacheck. If a stale Mason copy shadows it, run
`:MasonUninstall luacheck` and restart Neovim.

## LaTeX and Skim

If you used `bash bootstrap.sh --all`, MacTeX and Skim are already included.
For a core or manual setup, install them with Homebrew.

```sh
brew install --cask mactex-no-gui skim
```

Open a new shell and check `command -v latexmk`. If needed, add
`/Library/TeX/texbin` to your `PATH`.

In **Skim → Settings → Sync**, select **Custom**.

- **Command** — The output of `command -v nvim`.
- **Arguments** — `--headless -c "VimtexInverseSearch %line '%file'"`

In a TeX buffer, `<Space>ll` compiles and `<Space>lv` jumps to the PDF.
Shift–Command–click in Skim jumps back to the source. For a project that
requires shell escape, set it in that project's `.latexmkrc`:

```perl
$pdflatex = 'pdflatex -shell-escape %O %S';
```

## Optional

- For icons, install `font-jetbrains-mono-nerd-font` with Homebrew and select
  it in your terminal.
- For AI completion, follow the Supermaven setup prompt.
- Install AeroSpace if you use the reload-on-save hook for `aerospace.toml`.
