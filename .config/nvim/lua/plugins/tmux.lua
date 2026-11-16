vim.pack.add({ "https://github.com/alexghergh/nvim-tmux-navigation" }, { confirm = false })

local nvim_tmux_nav = require("nvim-tmux-navigation")
nvim_tmux_nav.setup({
  disable_when_zoomed = true, -- defaults to false
})
vim.keymap.set("n", "<C-h>", nvim_tmux_nav.NvimTmuxNavigateLeft)
vim.keymap.set("n", "<C-j>", nvim_tmux_nav.NvimTmuxNavigateDown)
vim.keymap.set("n", "<C-k>", nvim_tmux_nav.NvimTmuxNavigateUp)
vim.keymap.set("n", "<C-l>", nvim_tmux_nav.NvimTmuxNavigateRight)

-- Flag the tmux pane as running Neovim so tmux's is_vim check works even when
-- `ps -t #{pane_tty}` can't see nvim (e.g. when the shell runs inside `lig`).
local pane = vim.env.TMUX_PANE
if vim.env.TMUX and pane then
  local function set_flag(on)
    local args = { "tmux", "set-option", "-pq", "-t", pane }
    vim.list_extend(args, on and { "@pane-is-vim", "1" } or { "-u", "@pane-is-vim" })
    vim.system(args):wait()
  end
  local group = vim.api.nvim_create_augroup("TmuxPaneIsVim", { clear = true })
  vim.api.nvim_create_autocmd({ "VimEnter", "VimResume" }, {
    group = group,
    callback = function() set_flag(true) end,
  })
  vim.api.nvim_create_autocmd({ "VimLeavePre", "VimSuspend" }, {
    group = group,
    callback = function() set_flag(false) end,
  })
end
