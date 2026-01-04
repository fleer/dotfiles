vim.pack.add({ "https://github.com/mistweaverco/kulala.nvim" }, { confirm = false })

require("kulala").setup({
  global_keymaps = true,
  global_keymaps_prefix = "<leader>R",
  kulala_keymaps_prefix = "",
  lsp = {
    enable = true,
    formatter = true,
  },
})

vim.keymap.set("n", "<leader>Rs", require("kulala").run, { desc = "Execute HTTP request" })
vim.keymap.set("n", "<leader>Ra", require("kulala").run_all, { desc = "Execute all HTTP requests" })
