vim.pack.add(
  { "https://github.com/echasnovski/mini.icons", "https://github.com/nvim-tree/nvim-web-devicons" },
  { confirm = false }
)

package.preload["nvim-web-devicons"] = function()
  -- needed since it will be false when loading and mini will fail
  package.loaded["nvim-web-devicons"] = {}
  require("mini.icons").mock_nvim_web_devicons()
  return package.loaded["nvim-web-devicons"]
end
