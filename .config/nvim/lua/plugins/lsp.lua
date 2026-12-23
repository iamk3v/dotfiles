local servers = {
  "lua_ls",
  "pyright",
  "yamlls",
  "clangd",
  "gopls",
  "ts_ls",
  "jsonls",
  "html",
  "cssls",
  "texlab",
}

return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "mason-org/mason.nvim",
    "mason-org/mason-lspconfig.nvim",
    "saghen/blink.cmp",
  },
  config = function()
    require("mason").setup()
    require("mason-lspconfig").setup({
      ensure_installed = servers,
      automatic_enable = false,
    })

    vim.lsp.config("*", {
      capabilities = require("blink.cmp").get_lsp_capabilities(),
    })
    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          workspace = {
            library = {
              vim.env.VIMRUNTIME,
              vim.fn.stdpath("config") .. "/lua",
            },
          },
          diagnostics = {
            globals = { "vim" },
            -- Luacheck already reports unused locals (211).
            disable = vim.fn.executable("luacheck") == 1 and { "unused-local" } or nil,
          },
        },
      },
    })
    vim.lsp.config("html", {
      -- The embedded CSS validator requires a non-null lint settings object.
      settings = { css = { lint = { validProperties = {} } } },
    })

    local group = vim.api.nvim_create_augroup("UserLsp", { clear = true })

    vim.api.nvim_create_autocmd("LspAttach", {
      group = group,
      callback = function(event)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = event.buf, desc = "Go to definition" })
        vim.keymap.set("n", "<leader>ws", vim.lsp.buf.workspace_symbol, {
          buffer = event.buf, desc = "Workspace symbols",
        })
      end,
    })

    vim.diagnostic.config({
      virtual_lines = { current_line = true },
      virtual_text = false,
    })
    vim.api.nvim_create_autocmd("BufWritePre", {
      group = group,
      callback = function(event)
        if vim.g.disable_autoformat then
          return
        end
        local formatters = vim.lsp.get_clients({
          bufnr = event.buf,
          method = "textDocument/formatting",
        })
        if #formatters > 0 then
          vim.lsp.buf.format({ bufnr = event.buf })
        end
      end,
    })

    vim.lsp.enable(servers)
  end,
}
