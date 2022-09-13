local opt = vim.opt

-- Changed to use to lualine
-- opt.winbar = "%{%v:lua.require'config.winbar'.get_winbar()%}"

-- Treesitter based folding
opt.foldlevel = 20
opt.foldmethod = "expr"
opt.foldexpr = "nvim_treesitter#foldexpr()"

-- nvim-ufo based folding
--[[ opt.foldcolumn = "1" ]]
--[[ opt.foldlevel = 99 ]]
--[[ opt.foldlevelstart = -1 ]]
--[[ opt.foldenable = true ]]

-- Set scrollback size
opt.scrollback = 100000
