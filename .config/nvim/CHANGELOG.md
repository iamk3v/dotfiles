# Neovim changelog

## Unreleased · Fewer shortcuts

Press `Space p` in Normal mode to search all Snacks pickers. For example,
type `stash` and press Enter to browse Git stashes.

### Editing and navigation

| Old shortcut | Use instead |
| --- | --- |
| `Space i` | `ciw` changes the word under the cursor. |
| `Space a` | `caw` changes the word and adjacent whitespace. |
| `Space d` | `daw` deletes the word and adjacent whitespace. |
| Visual `Space p` | `P` pastes over the selection and keeps the copied text. |
| `Space w` | `Ctrl-W` starts a window command. Use `Ctrl-W w` for the next window. |
| `Space th` | `g.` toggles hidden files in Oil. |
| `Space l` | Linting runs automatically on buffer entry, save and leaving Insert mode. |

Which-key groups shortcuts by task. Press `Space` and pause to see them.
`H` and `L` still jump to the first nonblank character and end of line.
`Tab`, `Shift-Tab` and `Space 1`–`Space 5` still switch buffers.

### VimTeX

VimTeX now provides its own buffer-local `Space l` shortcuts. Use `Space ll`
to compile, `lk` to stop, `lc` to clean, `lv` to view the PDF, `le` for errors
and `li` for info, each after `Space`. **`Space lt` now opens the table of
contents. Use `Space lT` to toggle it.** `Space lf` still formats with LSP.

### Neovim LSP shortcuts

Keep using `gd` for definitions and `gD` for declarations. Use `K` for hover
documentation and `Space ws` for workspace symbols.

| Action | Old | Now |
| --- | --- | --- |
| Code actions | `Space ca` | `gra` in Normal or Visual mode |
| Rename symbol | `Space rn` | `grn` |
| References | `gR`, `Space rr` | `grr` |
| Implementations | `gI` | `gri` |
| Type definition | `gy` | `grt` |
| Document symbols | `Space ss` | `gO` |
| Workspace symbols | `Space sS` | `Space ws` |
| Signature help | `Space sh`, `Ctrl-H` | `Ctrl-S` in Insert mode |
| Diagnostic float | `Space vd` | `Ctrl-W d` |

`gR` enters Virtual Replace mode again. `gI` inserts at column one.

### Files, search and Git

`Space e` opens floating Yazi in place of the Snacks sidebar. Use `-` for
Oil and `Space x` to close a buffer. The duplicate `Space bd` is gone.

After `Space`, use these shortcuts for frequent actions.

| Group | Keys |
| --- | --- |
| Files | `Space` smart search, `,` buffers, `ff` files, `fc` config, `fr` recent |
| Search | `/` project text, `sw` word or selection, `sd` diagnostics, `sk` keymaps |
| Git | `gs` status, `gd` diff, `gl` log, `gb` blame line |
| Toggles | `uw` wrap, `ud` diagnostics, `uh` inlay hints |

Other pickers are available through `Space p`. Use `q:` for command history,
`q/` for search history and `:set spell!` for spelling.

## 2026-12-10 · Neovim 0.13

### Config changes

| Action | What happens now |
| --- | --- |
| Open a directory | `nvim .` and `:edit .` open Oil. Press `-` for the parent directory. |
| Jump to a definition | In an LSP buffer, `gd` uses the native definition command. An existing split or tab showing the target is reused when possible. The duplicate Snacks mapping was removed. |
| Read a diagnostic | Pause on a line for about half a second to see its diagnostics underneath. |
| Scroll to the end | The existing 10-line scroll margin now extends past the last line. |
| Edit Lua | LuaLS receives the Neovim runtime and config library paths as a list, as its settings require. |

### Built-in shortcuts in 0.13

Use these in Normal mode unless indicated. No multicursor plugin is required.

| Keys | Action |
| --- | --- |
| `Q` | Add or remove a cursor at the current position. |
| `zq*` | Place cursors on matches of the word under the cursor. |
| `Ctrl-L` / `gQ` | Clear the cursors / restore the previous set. |
| `ZR` | Restart Neovim and restore the session layout. Save your edits first. |
| `]N` / `[N` in Visual mode | Extend the syntax selection to the next / previous sibling node. |

**Try multicursor editing.** Put the cursor on a word that appears twice. Type
`zq*gvc`, type the replacement, press `Esc`, then `Ctrl-L`. Here `zq*`
places the cursors, `gv` selects each match, and `c` changes the selections.
Use `@a` to play macro register `a` and `@@` to repeat the last executed register.

For HTML with embedded JavaScript, visually select a few lines and run
`:Inspect` to see which languages highlight the selection. For spell suggestions,
toggle spelling with `:set spell!` and press `z=` on a misspelling to open the picker.

**Plugin note.** Bufferline currently uses the deprecated `vim.F.if_nil()`
highlight helper. Check `:checkhealth vim.deprecated` after a Bufferline update.

[Neovim 0.13 release notes](https://neovim.io/news/release-0.13/)
