-- See `:help vim.highlight.on_yank()`
local highlight_group = vim.api.nvim_create_augroup("YankHighlight", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.highlight.on_yank()
    vim.cmd([[if v:event.operator ==# 'y' | call system('/mnt/c/Windows/System32/clip.exe',@0) | endif]])
  end,
  group = highlight_group,
  pattern = "*",
})

-- === Set/Unset Relative Number ===
local numbertoggle = vim.api.nvim_create_augroup("numbertoggle", { clear = true })

vim.api.nvim_create_autocmd({ "BufEnter", "FocusGained", "InsertLeave", "WinEnter" }, {
	callback = function()
    vim.cmd([[if &nu && mode() != "i" | set rnu   | endif]])
	end,
	group = numbertoggle,
	pattern = "*",
})

vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost", "InsertEnter", "WinLeave" }, {
	callback = function()
    vim.cmd([[if &nu                  | set nornu | endif]])
	end,
	group = numbertoggle,
	pattern = "*",
})

-- Check if we need to reload the file when it changed
-- vim.api.nvim_create_autocmd("FocusGained", { command = "checktime" })

-- Go to last loc when opening a buffer
-- vim.api.nvim_create_autocmd("BufReadPre", {
--   pattern = "*",
--   callback = function()
--     vim.api.nvim_create_autocmd("FileType", {
--       pattern = "<buffer>",
--       once = true,
--       callback = function()
--         vim.cmd(
--           [[if &ft !~# 'commit\|rebase' && line("'\"") > 1 && line("'\"") <= line("$") | exe 'normal! g`"' | endif]]
--         )
--       end,
--     })
--   end,
-- })

-- windows to close
vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "OverseerForm",
    "OverseerList",
    "floggraph",
    "fugitive",
    "git",
    "help",
    "lspinfo",
    "man",
    "neotest-output",
    "neotest-summary",
    "qf",
    "query",
    "spectre_panel",
    "startuptime",
    "toggleterm",
    "tsplayground",
    "vim",
  },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
  end,
})

-- show cursor line only in active window
vim.api.nvim_create_autocmd({ "InsertLeave", "WinEnter" }, {
  callback = function()
    local ok, cl = pcall(vim.api.nvim_win_get_var, 0, "auto-cursorline")
    if ok and cl then
      vim.wo.cursorline = true
      vim.api.nvim_win_del_var(0, "auto-cursorline")
    end
  end,
})
vim.api.nvim_create_autocmd({ "InsertEnter", "WinLeave" }, {
  callback = function()
    local cl = vim.wo.cursorline
    if cl then
      vim.api.nvim_win_set_var(0, "auto-cursorline", cl)
      vim.wo.cursorline = false
    end
  end,
})

-- ============================================================================ "
-- ===                                 MISC.                                === "
-- ============================================================================ "

-- Create nice PDF from Markdown using eisvogel template
-- https://github.com/Wandmalfarbe/pandoc-latex-template
vim.api.nvim_command(
  ":command Md2pdf !pandoc % -o %:r.pdf --from markdown --template eisvogel --listings --pdf-engine=xelatex"
)
