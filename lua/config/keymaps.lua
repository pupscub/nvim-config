-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- Ghostty sends Cmd-Left/Right as Ctrl-A/Ctrl-E and Option/Ctrl-Left/Right as Esc-b/Esc-f.
-- Remap those insert-mode sequences to the macOS cursor motions you expect while coding.
map("i", "<C-a>", "<Home>", { desc = "Move to start of line" })
map("i", "<C-e>", "<End>", { desc = "Move to end of line" })
map("i", "<Esc>b", "<C-o>b", { desc = "Move to start of previous word" })
map("i", "<Esc>f", "<C-o>e", { desc = "Move to end of next word" })

local function clear_current_line()
  local row = vim.api.nvim_win_get_cursor(0)[1]
  vim.api.nvim_buf_set_lines(0, row - 1, row, false, { "" })
  vim.api.nvim_win_set_cursor(0, { row, 0 })
end

map("i", "<C-u>", clear_current_line, { desc = "Clear current line" })

local function goto_buffer(index)
  local mode = vim.api.nvim_get_mode().mode
  local resume_insert = mode:match("^[iR]") ~= nil
  local ok = pcall(vim.cmd, "BufferLineGoToBuffer " .. index)

  if not ok then
    local listed = vim.fn.getbufinfo({ buflisted = 1 })
    local target = listed[index]
    if target and target.bufnr and vim.api.nvim_buf_is_valid(target.bufnr) then
      vim.api.nvim_set_current_buf(target.bufnr)
    end
  end

  if resume_insert then
    vim.schedule(function()
      vim.cmd("startinsert")
    end)
  end
end

local function delete_current_buffer()
  local mode = vim.api.nvim_get_mode().mode
  local resume_insert = mode:match("^[iR]") ~= nil
  local ok = false

  if _G.Snacks and Snacks.bufdelete then
    ok = pcall(Snacks.bufdelete)
  end

  if not ok then
    ok = pcall(vim.cmd, "bdelete")
  end

  if ok and resume_insert then
    vim.schedule(function()
      vim.cmd("startinsert")
    end)
  end
end

local function search_current_buffer()
  if _G.Snacks and Snacks.picker and Snacks.picker.lines then
    Snacks.picker.lines()
    return
  end

  local keys = vim.api.nvim_get_mode().mode:match("^[iR]") and "<Esc>/" or "/"
  vim.api.nvim_feedkeys(vim.keycode(keys), "n", false)
end

local function search_repo()
  if _G.Snacks and Snacks.picker and Snacks.picker.grep then
    Snacks.picker.grep()
    return
  end

  vim.notify("Repo search is unavailable because Snacks picker is not loaded.", vim.log.levels.ERROR)
end

local function has_workspace_symbol_provider()
  local method = vim.lsp.protocol.Methods.workspace_symbol

  for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
    if client:supports_method(method) then
      return true
    end
  end

  return false
end

local function has_document_symbol_provider()
  local method = vim.lsp.protocol.Methods.textDocument_documentSymbol

  for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
    if client:supports_method(method, { bufnr = 0 }) then
      return true
    end
  end

  return false
end

local function search_workspace_symbols()
  if _G.Snacks and Snacks.picker then
    if Snacks.picker.lsp_workspace_symbols and has_workspace_symbol_provider() then
      Snacks.picker.lsp_workspace_symbols()
      return
    end

    if Snacks.picker.lsp_symbols and has_document_symbol_provider() then
      vim.notify("Workspace symbol search is unavailable for this LSP. Showing symbols from the current file instead.", vim.log.levels.INFO)
      Snacks.picker.lsp_symbols()
      return
    end
  end

  vim.notify("No symbol-aware LSP is attached. Use `gd` on a function call to jump to its definition, or use Cmd+Shift+F for plain text search.", vim.log.levels.WARN)
end

local function undo_change()
  local mode = vim.api.nvim_get_mode().mode

  if mode:match("^[iR]") then
    vim.api.nvim_feedkeys(vim.keycode("<C-o>u"), "n", false)
    return
  end

  vim.cmd.undo()
end

local function feed_keys(keys)
  vim.api.nvim_feedkeys(vim.keycode(keys), "nt", false)
end

local function extend_selection(starter, motion)
  local mode = vim.api.nvim_get_mode().mode

  if mode == "s" or mode == "S" or mode == "\19" then
    feed_keys("<C-O>" .. motion)
    return
  end

  if mode == "v" or mode == "V" or mode == "\22" then
    feed_keys(motion)
    return
  end

  feed_keys(starter .. "<C-O>" .. motion)
end

local function extend_line_selection(direction)
  local mode = vim.api.nvim_get_mode().mode

  if mode == "V" then
    feed_keys(direction)
    return
  end

  if mode == "v" or mode == "\22" then
    feed_keys("V" .. direction)
    return
  end

  if mode == "s" or mode == "S" or mode == "\19" or mode:match("^[iR]") then
    feed_keys("<Esc>V" .. direction)
    return
  end

  feed_keys("V" .. direction)
end

for i = 1, 9 do
  map({ "n", "i" }, "<C-D-" .. i .. ">", function()
    goto_buffer(i)
  end, { desc = "Go to buffer " .. i })
end

map({ "n", "i" }, "<C-D-w>", delete_current_buffer, { desc = "Close current buffer" })
map({ "n", "i" }, "<C-D-t>", search_workspace_symbols, { desc = "Search workspace symbols" })
map({ "n", "i" }, "<D-f>", search_current_buffer, { desc = "Search current file" })
map({ "n", "i" }, "<D-S-f>", search_repo, { desc = "Search repo" })
map({ "n", "i" }, "<D-z>", undo_change, { desc = "Undo change" })
map({ "n", "i", "s", "x" }, "<C-D-h>", function()
  extend_selection("<S-Home>", "0")
end, { desc = "Select to start of line" })

map({ "n", "i", "s", "x" }, "<C-D-l>", function()
  extend_selection("<S-End>", "$")
end, { desc = "Select to end of line" })

map({ "n", "i", "s", "x" }, "<C-D-k>", function()
  extend_line_selection("k")
end, { desc = "Select line up" })

map({ "n", "i", "s", "x" }, "<C-D-j>", function()
  extend_line_selection("j")
end, { desc = "Select line down" })

map({ "n", "i", "s", "x" }, "<C-S-Left>", function()
  extend_selection("<S-Left>", "b")
end, { desc = "Select word left" })

map({ "n", "i", "s", "x" }, "<C-S-Right>", function()
  extend_selection("<S-Right>", "e")
end, { desc = "Select word right" })

-- Treat a "block" as the next/previous blank-line-delimited paragraph of code.
map({ "n", "i", "s", "x" }, "<C-S-Up>", function()
  extend_selection("<S-Up>", "{")
end, { desc = "Select code block up" })

map({ "n", "i", "s", "x" }, "<C-S-Down>", function()
  extend_selection("<S-Down>", "}")
end, { desc = "Select code block down" })

map({ "n", "i", "s", "x" }, "<C-S-Home>", function()
  extend_selection("<S-Home>", "gg")
end, { desc = "Select to start of file" })

map({ "n", "i", "s", "x" }, "<C-S-End>", function()
  extend_selection("<S-End>", "G")
end, { desc = "Select to end of file" })
