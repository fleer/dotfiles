vim.pack.add({ "https://github.com/echasnovski/mini.indentscope" }, { confirm = false })

require("mini.indentscope").setup({
  -- symbol = "▏",
  symbol = "│",
  options = { try_as_border = true },
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "help", "alpha", "dashboard", "neo-tree", "Trouble", "lazy", "mason", "neotest-summary" },
  callback = function()
    vim.b.miniindentscope_disable = true
  end,
})
