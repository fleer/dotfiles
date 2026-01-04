vim.pack.add({
  "https://github.com/tpope/vim-dadbod",
  "https://github.com/kristijanhusak/vim-dadbod-ui",
  -- For autocompletion
  -- https://alpha2phi.medium.com/neovim-lsp-enhanced-a3d313abee65
  "https://github.com/kristijanhusak/vim-dadbod-completion",
}, { confirm = false })

vim.keymap.set("n", "<leader>du", "<cmd>DBUIToggle<CR>", { desc = "Toggle DB UI" })
-- { "<leader>df", "<cmd>DBUIFindBuffer<CR>", desc = "Find Buffer" },
-- { "<leader>dr", "<cmd>DBUIRenameBuffer<CR>", desc = "Rename Buffer" },
-- { "<leader>dl", "<cmd>DBUILastQueryInfo<CR>", desc = "Last Query Info" },
vim.cmd([[
let g:db_ui_save_location = '~/.config/db_ui'
]])
