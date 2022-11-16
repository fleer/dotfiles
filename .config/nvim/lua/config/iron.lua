local M = {}

function M.setup()

  require("iron.core").setup {
  config = {
    -- Whether a repl should be discarded or not
    scratch_repl = true,
    -- Your repl definitions come here
    repl_definition = {
      sh = {
        command = {"zsh"}
      }
    },
    -- How the repl window will be displayed
    -- See below for more information
    repl_open_cmd = require('iron.view').split("40%"),
  },
  -- Iron doesn't set keymaps by default anymore.
  -- You can set them here or manually add keymaps to the functions in iron.core
  keymaps = {
    send_motion = "<leader>rr",
    visual_send = "<leader>rr",
    --[[ send_file = "<leader>sf", ]]
    send_line = "<leader>rl",
    --[[ send_mark = "<leader>sm", ]]
    --[[ mark_motion = "<leader>mc", ]]
    --[[ mark_visual = "<leader>mc", ]]
    --[[ remove_mark = "<leader>md", ]]
    --[[ cr = "<leader>s<cr>", ]]
    --[[ interrupt = "<leader>s<space>", ]]
    exit = "<leader>rq",
    clear = "<leader>rc",
  },
  -- If the highlight is on, you can change how it looks
  -- For the available options, check nvim_set_hl
  highlight = {
    italic = true
  },

}
-- iron also has a list of commands, see :h iron-commands for all available commands
--[[ vim.keymap.set('n', '<leader>rs', '<cmd>IronRepl<cr>') ]]
--[[ vim.keymap.set('n', '<leader>rr', '<cmd>IronRestart<cr>') ]]
--[[ vim.keymap.set('n', '<leader>rf', '<cmd>IronFocus<cr>') ]]

end

return M

