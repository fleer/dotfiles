local M = {}

-- Append the current cursor position to the quickfix list
function M.add_cursor()
  local buf = vim.api.nvim_get_current_buf()
  local cursor = vim.api.nvim_win_get_cursor(0)
  local row, col = cursor[1], cursor[2]

  local item = {
    lnum = row,
    col = col + 1, -- quickfix columns are 1-based
    text = vim.trim(vim.api.nvim_get_current_line()),
  }
  local name = vim.api.nvim_buf_get_name(buf)
  if name ~= "" then
    item.filename = name
  else
    item.bufnr = buf
  end

  vim.fn.setqflist({}, "a", { items = { item } })

  local label = name ~= "" and vim.fn.fnamemodify(name, ":t") or ("buffer " .. buf)
  vim.notify(("Added to quickfix: %s:%d"):format(label, row))
end

-- Clear the quickfix list
function M.clear()
  vim.fn.setqflist({}, "r", { items = {} })
end

vim.keymap.set("n", "<leader>qa", M.add_cursor, { desc = "Add cursor position to Quickfix" })
vim.keymap.set("n", "<leader>qc", M.clear, { desc = "Clear Quickfix list" })

return M
