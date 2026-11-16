vim.pack.add(
  { "https://github.com/MeanderingProgrammer/markdown.nvim", "https://github.com/echasnovski/mini.icons" },
  { confirm = false }
)

require("render-markdown").setup({
  file_types = { "markdown", "pandoc.markdown" },
  html = { enabled = false },
  latex = { enabled = false },
})
