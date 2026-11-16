vim.pack.add(
  { "https://github.com/stevearc/oil.nvim", "https://github.com/malewicz1337/oil-git.nvim" },
  { confirm = false }
)

require("oil").setup({
  delete_to_trash = true,
  -- Restore window options to previous values when leaving an oil buffer
  restore_win_options = true,
  -- Skip the confirmation popup for simple operations
  skip_confirm_for_simple_edits = true,
  -- Free <C-h>/<C-l> for window/tmux navigation (see plugins/tmux.lua)
  keymaps = {
    ["<C-h>"] = false,
    ["<C-l>"] = false,
    ["<C-x>"] = { "actions.select", opts = { horizontal = true } },
  },
  view_options = {
    -- Show files and directories that start with "."
    show_hidden = true,
    natural_order = true,
    is_always_hidden = function(name, _)
      return name == ".." or name == ".git"
    end,
  },
  win_options = {
    signcolumn = "yes:2",
  },
})

-- Open Parent Directory
vim.keymap.set("n", "-", "<cmd>lua require('oil').open()<CR>")

require("oil-git").setup({
  debounce_ms = 50,
  show_file_highlights = true,
  show_directory_highlights = true,
  show_file_symbols = true,
  show_directory_symbols = true,
  show_ignored_files = false, -- Show ignored file status
  show_ignored_directories = false, -- Show ignored directory status
  symbol_position = "signcolumn", -- "eol", "signcolumn", or "none"
  can_use_signcolumn = nil, -- Optional callback(bufnr): nil|bool|string
  ignore_gitsigns_update = false, -- Ignore GitSignsUpdate events (fallback for flickering)
  debug = false, -- false, "minimal", or "verbose"
  symbols = {
    file = {
      added = "",
      modified = "",
      renamed = "",
      deleted = "",
      copied = "󰆏",
      conflict = "",
      untracked = "",
      ignored = "",
    },
    directory = {
      added = "",
      modified = "",
      renamed = "",
      deleted = "",
      copied = "󰆏",
      conflict = "",
      untracked = "",
      ignored = "",
    },
  },

  -- Colors (only applied if highlight groups don't exist)
  highlights = {
    OilGitAdded = { fg = "#a6e3a1" },
    OilGitModifiedStaged = { fg = "#f9e2af" },
    OilGitModifiedUnstaged = { fg = "#e5c890" },
    OilGitRenamed = { fg = "#cba6f7" },
    OilGitDeleted = { fg = "#f38ba8" },
    OilGitCopied = { fg = "#cba6f7" },
    OilGitConflict = { fg = "#fab387" },
    OilGitUntracked = { fg = "#89b4fa" },
    OilGitIgnored = { fg = "#6c7086" },
  },
})
