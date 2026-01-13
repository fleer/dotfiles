vim.pack.add({
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
}, { confirm = false })

require("catppuccin").setup({
  flavour = "mocha",
  transparent_background = false,
  float = {
    transparent = false,
    solid = true,
  },
})

vim.cmd.colorscheme("catppuccin")
