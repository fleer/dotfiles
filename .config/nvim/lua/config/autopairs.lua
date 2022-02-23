local M = {}

function M.setup()
  local npairs = require "nvim-autopairs"
  npairs.setup {
    check_ts = true,
    disable_filetype = { "TelescopePrompt" , "guihua", "guihua_rust", "clap_input" }
  }
  npairs.add_rules(require "nvim-autopairs.rules.endwise-lua")
end

return M
