local Snacks
local logo = [[
  ██╗  ██╗ █████╗ ██████╗ ███████╗██╗      █████╗ ███╗   ██╗██████╗     ██████╗  █████╗  █████╗ ███████╗
  ██║  ██║██╔══██╗██╔══██╗██╔════╝██║     ██╔══██╗████╗  ██║██╔══██╗    ██╔══██╗██╔══██╗██╔══██╗██╔════╝
  ███████║███████║██║  ██║█████╗  ██║     ███████║██╔██╗ ██║██║  ██║    ██████╔╝███████║███████║███████╗
  ██╔══██║██╔══██║██║  ██║██╔══╝  ██║     ██╔══██║██║╚██╗██║██║  ██║    ██╔══██╗██╔══██║██╔══██║╚════██║
  ██║  ██║██║  ██║██████╔╝███████╗███████╗██║  ██║██║ ╚████║██████╔╝    ██║  ██║██║  ██║██║  ██║███████║
  ╚═╝  ╚═╝╚═╝  ╚═╝╚═════╝ ╚══════╝╚══════╝╚═╝  ╚═╝╚═╝  ╚═══╝╚═════╝     ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝

]]

local function unstaged_changes()
  local root = Snacks.git.get_root()
  if not root then return end

  -- Git exits with 1 when there are unstaged changes.
  vim.fn.system({ "git", "-C", root, "diff", "--quiet" })
  if vim.v.shell_error ~= 1 then return end

  return {
    section = "terminal",
    title = "Unstaged Changes",
    cmd = { "git", "-C", root, "--no-pager", "diff", "--stat" },
    height = 5,
    indent = 2,
    padding = 2,
    ttl = 0,
  }
end

local function picker(key, source, desc)
  return { key, function() Snacks.picker[source]() end, desc = desc }
end

return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    bigfile = { enabled = true },
    indent = { enabled = true },
    input = { enabled = true },
    notifier = { enabled = true },
    picker = { enabled = true },
    quickfile = { enabled = true },
    statuscolumn = { enabled = true },
    words = { enabled = true },
    styles = { notification = { wo = { wrap = true } } },
    dashboard = {
      enabled = true,
      preset = { header = logo },
      sections = {
        { section = "header" },
        unstaged_changes,
        { section = "keys", gap = 1, padding = 1 },
        { section = "startup" },
      },
    },
  },
  keys = {
    -- Files
    picker("<leader>p", "pickers", "All Pickers"),
    picker("<leader><space>", "smart", "Smart Find Files"),
    picker("<leader>,", "buffers", "Buffers"),
    picker("<leader>ff", "files", "Find Files"),
    { "<leader>fc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Find Config File" },
    picker("<leader>fr", "recent", "Recent"),

    -- Git
    picker("<leader>gs", "git_status", "Git Status"),
    picker("<leader>gd", "git_diff", "Git Diff (Hunks)"),
    picker("<leader>gl", "git_log", "Git Log"),
    { "<leader>gb", function() Snacks.git.blame_line() end, desc = "Git Blame Line" },

    -- Search and navigation
    picker("<leader>/", "grep", "Grep"),
    { "<leader>sw", function() Snacks.picker.grep_word() end, mode = { "n", "x" }, desc = "Visual selection or word" },
    picker("<leader>sk", "keymaps", "Keymaps"),
    picker("<leader>sd", "diagnostics", "Diagnostics"),
    picker("gD", "lsp_declarations", "Goto Declaration"),
  },
  config = function(_, opts)
    Snacks = require("snacks")
    Snacks.setup(opts)

    Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
    Snacks.toggle.diagnostics():map("<leader>ud")
    Snacks.toggle.inlay_hints():map("<leader>uh")
  end,
}
