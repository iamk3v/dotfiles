# Neovim changelog

## 2026-12-10 · Neovim 0.13

### Config changes

| Action | What happens now |
| --- | --- |
| Open a directory | `nvim .` and `:edit .` open Oil. Press `-` for the parent directory or `Space e` for the Snacks sidebar. |
| Jump to a definition | In an LSP buffer, `gd` uses the native definition command. An existing split or tab showing the target is reused when possible. The duplicate Snacks mapping was removed. |
| Read a diagnostic | Pause on a line for about half a second to see its diagnostics underneath. In an LSP buffer, `Space vd` opens the diagnostic float on demand. |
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
toggle spelling with `Space us` and press `z=` on a misspelling to open the picker.

**Plugin note.** Bufferline currently uses the deprecated `vim.F.if_nil()`
highlight helper. Check `:checkhealth vim.deprecated` after a Bufferline update.

[Neovim 0.13 release notes](https://neovim.io/news/release-0.13/)
