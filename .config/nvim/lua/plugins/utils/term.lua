local M = {}

local Terminal = require("toggleterm.terminal").Terminal

-- Custom command to launch OpenCode
local opencode = "opencode"

local opencode_client = Terminal:new({
  cmd = opencode,
  dir = "git_dir",
  hidden = true,
  direction = "float",
  float_opts = {
    border = "double",
  },
})

function M.opencode_client_toggle()
  opencode_client:toggle()
end

-- Git client
local git_tui = "lazygit"

local git_client = Terminal:new({
  cmd = git_tui,
  dir = "git_dir",
  hidden = true,
  direction = "float",
  float_opts = {
    border = "double",
  },
})

function M.git_client_toggle()
  git_client:toggle()
end

-- Committizen
local git_cz = "git cz"

local git_commit = Terminal:new({
  cmd = git_cz,
  dir = "git_dir",
  hidden = true,
  direction = "float",
  float_opts = {
    border = "double",
  },
})

function M.git_commit_toggle()
  git_commit:toggle()
end

-- Docker
local docker_tui = "lazydocker"

local docker_client = Terminal:new({
  cmd = docker_tui,
  dir = "git_dir",
  hidden = true,
  direction = "float",
  float_opts = {
    border = "double",
  },
})

function M.docker_client_toggle()
  docker_client:toggle()
end

--  Open a terminal

local function default_on_open(term)
  vim.cmd("stopinsert")
  vim.api.nvim_buf_set_keymap(term.bufnr, "n", "q", "<cmd>close<CR>", { noremap = true, silent = true })
end

function M.open_term(cmd, opts)
  opts = opts or {}
  opts.size = opts.size or vim.o.columns * 0.5
  opts.direction = opts.direction or "vertical"
  opts.on_open = opts.on_open or default_on_open
  opts.on_exit = opts.on_exit or nil

  local new_term = Terminal:new({
    cmd = cmd,
    dir = "git_dir",
    auto_scroll = false,
    close_on_exit = false,
    start_in_insert = false,
    on_open = opts.on_open,
    on_exit = opts.on_exit,
  })
  new_term:open(opts.size, opts.direction)
end

return M
