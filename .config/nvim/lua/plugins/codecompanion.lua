vim.pack.add({ "https://www.github.com/nvim-lua/plenary.nvim" })
vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })
vim.pack.add({
  {
    src = "https://www.github.com/olimorris/codecompanion.nvim",
    -- version = vim.version.range("^19.0.0"),
  },
})

-- Somewhere in your config
require("codecompanion").setup({
  interactions = {
    inline = {
      adapter = {
        name = "copilot",
        model = "claude-opus-5.5",
      },
    },
  },
})

vim.keymap.set({ "n", "v" }, "<LocalLeader>c", "<cmd>CodeCompanionActions<cr>", { noremap = true, silent = true })
vim.keymap.set({ "n", "v" }, "<LocalLeader>a", "<cmd>CodeCompanionChat Toggle<cr>", { noremap = true, silent = true })
vim.keymap.set("v", "ga", "<cmd>CodeCompanionChat Add<cr>", { noremap = true, silent = true })

-- Expand 'cc' into 'CodeCompanion' in the command line
vim.cmd([[cab cc CodeCompanion]])
