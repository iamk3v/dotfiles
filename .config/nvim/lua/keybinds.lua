-- Keymaps
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move lines down in visual" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move lines up in visual" })

vim.keymap.set("n", "<leader>e", function()
  if vim.fn.executable("yazi") == 0 then
    return vim.notify("Install Yazi with brew install yazi", vim.log.levels.ERROR)
  end

  local api = vim.api
  local origin = api.nvim_get_current_win()
  local start = vim.fn.getcwd()
  if vim.bo.filetype == "oil" then
    start = require("oil").get_current_dir() or start
  elseif vim.bo.buftype == "" and vim.fn.filereadable(vim.fn.expand("%:p")) == 1 then
    start = api.nvim_buf_get_name(0)
  end

  local chooser = vim.fn.tempname()
  local buf = api.nvim_create_buf(false, true)
  vim.bo[buf].bufhidden = "wipe"
  local win = api.nvim_open_win(buf, true, {
    relative = "editor", style = "minimal", border = "rounded",
    width = math.floor(vim.o.columns * 0.9), height = math.floor(vim.o.lines * 0.8),
    col = math.floor(vim.o.columns * 0.05), row = math.floor(vim.o.lines * 0.1),
  })

  local function finish(_, code)
    local files = vim.fn.filereadable(chooser) == 1 and vim.fn.readfile(chooser) or {}
    vim.fn.delete(chooser)
    if not api.nvim_win_is_valid(win) then return end
    api.nvim_win_close(win, true)
    if code ~= 0 then
      return vim.notify("Yazi exited with code " .. code, vim.log.levels.ERROR)
    end
    if not api.nvim_win_is_valid(origin) then return end

    -- Show the first selection and keep the others in the buffer list.
    for i, path in ipairs(files) do
      local selected = vim.fn.bufadd(path)
      vim.bo[selected].buflisted = true
      if i == 1 then api.nvim_win_set_buf(origin, selected) end
    end
  end

  local job = vim.fn.jobstart({ "yazi", "--chooser-file", chooser, start }, {
    term = true, on_exit = vim.schedule_wrap(finish),
  })
  if job <= 0 then return finish(job, job) end
  vim.cmd.startinsert()
end, { desc = "Open Yazi" })

vim.keymap.set("n", "<leader>sr", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
  { desc = "Search and replace cursor word" })

vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Move half page down" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Move half page up" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Move to next search result" })     -- Keep cursor on the center of the screen when going to next word in search
vim.keymap.set("n", "N", "Nzzzv", { desc = "Move to previous search result" }) -- Keep cursor on the center of the screen when going to previous word in search

-- Stay in indent mode
vim.keymap.set("v", "<", "<gv", { desc = "Indent left" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right" })

vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Copy to system clipboard" })
vim.keymap.set("n", "<leader>Y", [["+Y]], { desc = "Copy to system clipboard" })

vim.keymap.set("n", "H", "^", { desc = "Move to first non-blank character" })
vim.keymap.set("n", "L", "$", { desc = "Move to last non-blank character" })
-- vim.keymap.set("n", "J", "6j") -- Move 6 down
-- vim.keymap.set("n", "K", "6k") -- Move 6 up

-- vim.keymap.set("t", "<esc><esc>", "<c-\\><c-n>") -- Exit terminal mode back to normal mode

-- Toggle autoformat on save
vim.keymap.set("n", "<leader>tf", function()
  vim.g.disable_autoformat = not vim.g.disable_autoformat
  if vim.g.disable_autoformat then
    vim.notify("Autoformatting disabled", vim.log.levels.INFO)
  else
    vim.notify("Autoformatting enabled", vim.log.levels.INFO)
  end
end, { desc = "Toggle autoformat on save" })

-- Trigger formatting
vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format, { desc = 'Format buffer with LSP' })
