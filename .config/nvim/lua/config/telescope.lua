local M = {}

function M.setup()
  local telescope = require "telescope"
  telescope.setup {
    defaults = {
      vimgrep_arguments = {
        'rg',
        '--color=never',
        '--no-heading',
        '--with-filename',
        '--line-number',
        '--column',
        '--smart-case'
      },
      prompt_prefix = "> ",
      selection_caret = "> ",
      entry_prefix = "  ",
      initial_mode = "insert",
      selection_strategy = "reset",
      sorting_strategy = "descending",
      layout_strategy = "horizontal",
      layout_config = {
        horizontal = {
          mirror = false,
        },
        vertical = {
          mirror = false,
        },
      },
      file_sorter = require 'telescope.sorters'.get_fuzzy_file,
      file_ignore_patterns = {"node_modules"},
      generic_sorter = require 'telescope.sorters'.get_generic_fuzzy_sorter,
      winblend = 0,
      border = {},
      borderchars = { '─', '│', '─', '│', '╭', '╮', '╯', '╰' },
      color_devicons = true,
      use_less = true,
      path_display = {},
      set_env = { ['COLORTERM'] = 'truecolor' }, -- default = nil,
      file_previewer = require 'telescope.previewers'.vim_buffer_cat.new,
      grep_previewer = require 'telescope.previewers'.vim_buffer_vimgrep.new,
      qflist_previewer = require 'telescope.previewers'.vim_buffer_qflist.new,
      -- Developer configurations: Not meant for general override
      buffer_previewer_maker = require 'telescope.previewers'.buffer_previewer_maker
    },
    extensions = {
      -- project = {
      --   hidden_files = false,
      --   theme = "dropdown",
      -- },
      aerial = {
        show_nesting = true,
      },
    }
  }

  telescope.load_extension "project" -- telescope-project.nvim
  telescope.load_extension "aerial"
  telescope.load_extension "file_browser"

  -- vim.api.nvim_set_keymap(
  --   'n',
  --   '<leader>pp',
  --   ":lua require'telescope'.extensions.project.project{display_type = 'full'}<CR>",
  --   { noremap = true, silent = true }
  -- )
  --
  -- vim.api.nvim_set_keymap(
  --   'n',
  --   '<leader>ff',
  --   '<cmd>Telescope find_files<cr>',
  --   { noremap = true, silent = true }
  -- )
  -- vim.api.nvim_set_keymap(
  --   'n',
  --   '<leader>fg',
  --   '<cmd>Telescope live_grep<cr>',
  --   { noremap = true, silent = true }
  -- )
  -- vim.api.nvim_set_keymap(
  --   'n',
  --   '<leader>fb',
  --   '<cmd>Telescope buffers<cr>',
  --   { noremap = true, silent = true }
  -- )
  -- vim.api.nvim_set_keymap(
  --   'n',
  --   '<leader>fh',
  --   '<cmd>Telescope help_tags<cr>',
  --   { noremap = true, silent = true }
  -- )
  -- vim.api.nvim_set_keymap(
  --   'n',
  --   '<leader>fs',
  --   '<cmd>Telescope lsp_document_symbols<cr>',
  --   { noremap = true, silent = true }
  -- )
  -- vim.api.nvim_set_keymap(
  --   'n',
  --   '<leader>fw',
  --   '<cmd>Telescope lsp_dynamic_workspace_symbols<cr>',
  --   { noremap = true, silent = true }
  -- )
end

return M
