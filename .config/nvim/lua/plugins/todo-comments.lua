vim.pack.add({
  "https://github.com/folke/todo-comments.nvim",
  "https://github.com/nvim-lua/plenary.nvim",
}, { confirm = false })

local todo = require("todo-comments")
todo.setup()

vim.keymap.set("n", "]t", function()
  todo.jump_prev()
end, { desc = "Next todo comment" })

vim.keymap.set("n", "[t", function()
  todo.jump_prev()
end, { desc = "Previous todo comment" })
