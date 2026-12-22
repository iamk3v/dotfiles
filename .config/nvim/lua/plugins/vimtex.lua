return {
  "lervag/vimtex",
  lazy = false, -- Skim calls VimtexInverseSearch before any TeX buffer opens.
  init = function()
    -- VimTeX basic config
    vim.g.vimtex_view_method = "skim"
    vim.g.vimtex_compiler_method = "latexmk"
    vim.g.vimtex_view_skim_sync = 1
    vim.g.vimtex_view_skim_activate = 1

    -- VimTeX compiler config
    vim.g.vimtex_compiler_latexmk = {
      options = {
        "-verbose",
        "-file-line-error",
        "-synctex=1",
        "-interaction=nonstopmode",
      },
    }

    vim.g.vimtex_mappings_prefix = "<leader>l"
  end,
}
