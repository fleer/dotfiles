return {
  "nvim-telescope/telescope.nvim",
  dependencies = {
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    { "nvim-telescope/telescope-media-files.nvim" },
    -- needed by media files
    { "nvim-lua/popup.nvim" },
  },
  cmd = "Telescope",
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find Files" },
    { "<leader>fm", "<cmd>Telescope media_files<cr>", desc = "Find Media Files" },
    { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
    { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Grep" },
    { "<leader>zc", function() require("telescope.builtin").colorscheme({ enable_preview = true }) end,
      desc = "Colorscheme", },
  },
   config = function(_, _)
    local telescope = require "telescope"
    local actions = require "telescope.actions"
    local actions_layout = require "telescope.actions.layout"
    local mappings = {
      i = {
        ["<C-n>"] = actions.move_selection_next,
        ["<C-p>"] = actions.move_selection_previous,
        ["<C-j>"] = actions.cycle_history_next,
        ["<C-k>"] = actions.cycle_history_prev,
        ["?"] = actions_layout.toggle_preview,
      },
    }
    local opts = {
      defaults = {
        mappings = mappings,
        border = {},
        borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
        color_devicons = true,
      },
      pickers = {
        find_files = {
          theme = "dropdown",
          previewer = false,
          hidden = true,
          find_command = { "rg", "--files", "--hidden", "-g", "!.git" },
        },
        git_files = {
          theme = "dropdown",
          previewer = false,
        },
        buffers = {
          theme = "dropdown",
          previewer = false,
        },
      },
      extensions = {
        media_files = {
          -- filetypes whitelist
          -- defaults to {"png", "jpg", "mp4", "webm", "pdf"}
          filetypes = {"png", "webp", "jpg", "jpeg"},
          -- find command (defaults to `fd`)
          find_cmd = "rg"
        }
      },
  }
    telescope.setup(opts)
    telescope.load_extension "fzf"
    telescope.load_extension "media_files"
  end,
}
