vim.pack.add({ "https://github.com/lewis6991/gitsigns.nvim" }, { confirm = false })

local solid_bar = "│"
local dashed_bar = "┊"
local arrow = ""
require("gitsigns").setup({
  current_line_blame = true,
  signs = {
    add = { text = solid_bar },
    untracked = { text = solid_bar },
    change = { text = solid_bar },
    delete = { text = arrow },
    topdelete = { text = arrow },
    changedelete = { text = solid_bar },
  },
  signs_staged = {
    add = { text = dashed_bar },
    untracked = { text = dashed_bar },
    change = { text = dashed_bar },
    changedelete = { text = dashed_bar },
    delete = { text = arrow },
    topdelete = { text = arrow },
  },
})
