-- _G.lsp_progress = ""
--
-- vim.api.nvim_create_autocmd("LspProgress", {
--   callback = function(ev)
--     local client = vim.lsp.get_client_by_id(ev.data.client_id)
--     local name = client and client.name or "LSP"
--
--     local value = ev.data.params.value
--     local parts = {}
--     table.insert(parts, "[" .. name .. "]")
--
--     if value.kind == "end" then
--       table.insert(parts, "✔ Done")
--     else
--       if value.title and value.title ~= "" then
--         table.insert(parts, value.title)
--       end
--
--       if value.message and value.message ~= "" then
--         table.insert(parts, value.message)
--       end
--
--       if value.percentage then
--         table.insert(parts, string.format("(%d%%%%)", value.percentage))
--       end
--     end
--     _G.lsp_progress = table.concat(parts, " ")
--     if value.kind == "end" then
--       vim.defer_fn(function()
--         _G.lsp_progress = ""
--         vim.cmd("redrawstatus")
--       end, 5000)
--     end
--
--     vim.cmd("redrawstatus")
--   end,
-- })
--
-- function _G.get_lsp_progress()
--   local current_win = tonumber(vim.g.actual_curwin) or vim.api.nvim_get_current_win()
--   local statusline_win = vim.api.nvim_get_current_win()
--   if current_win == statusline_win then
--     return _G.lsp_progress
--   end
--   return ""
-- end
--
-- vim.opt.statusline = "%f %h%m%r%=%{%v:lua.get_lsp_progress()%}"

-- internal state for toggles
local state = {
  show_path = true,
  show_branch = true,
}

-- config for placeholders + highlighting
local config = {
  icons = {
    path = "",
    branch_hidden = "",
  },
  placeholder_hl = "StatusLineDim", -- a dim highlight group we define below
}

-- helper to wrap text in a statusline highlight group
local function hl(group, text)
  return string.format("%%#%s#%s%%*", group, text)
end

-- set (or link) the dim highlight once
vim.api.nvim_set_hl(0, config.placeholder_hl, {}) -- create if missing
-- Link to Comment to keep it dim; adjust as you like
vim.api.nvim_set_hl(0, config.placeholder_hl, { link = "Comment" })

local function filepath()
  local fpath = vim.fn.fnamemodify(vim.fn.expand("%"), ":~:.:h")

  if fpath == "" or fpath == "." then
    return ""
  end

  if state.show_path then
    return string.format("%%<%s/", fpath)
  end

  return hl(config.placeholder_hl, config.icons.path .. "/")
end

local function git()
  local git_info = vim.b.gitsigns_status_dict
  if not git_info or git_info.head == "" then
    return ""
  end

  local head = git_info.head
  local added = git_info.added and (" +" .. git_info.added) or ""
  local changed = git_info.changed and (" ~" .. git_info.changed) or ""
  local removed = git_info.removed and (" -" .. git_info.removed) or ""
  if git_info.added == 0 then
    added = ""
  end
  if git_info.changed == 0 then
    changed = ""
  end
  if git_info.removed == 0 then
    removed = ""
  end

  if not state.show_branch then
    head = hl(config.placeholder_hl, config.icons.branch_hidden)
  end

  return table.concat({
    "[ ",
    head,
    added,
    changed,
    removed,
    "]",
  })
end

local function diagnostics()
  local status = vim.diagnostic.status()

  if not status or status == "" then
    return ""
  end

  return "[" .. status .. "]"
end

Statusline = {}

function Statusline.active()
  return table.concat({
    "[",
    filepath(),
    "%t] ",
    git(),
    " ",
    diagnostics(),
    "%=",
    "%y [%P %l:%c]",
  })
end

function Statusline.inactive()
  return " %t"
end

function Statusline.toggle_path()
  state.show_path = not state.show_path
  vim.cmd("redrawstatus")
end

function Statusline.toggle_branch()
  state.show_branch = not state.show_branch
  vim.cmd("redrawstatus")
end

-- vim.keymap.set("n", "<leader>sp", function()
--   Statusline.toggle_path()
-- end, { desc = "Toggle statusline path" })
-- vim.keymap.set("n", "<leader>sb", function()
--   Statusline.toggle_branch()
-- end, { desc = "Toggle statusline git branch" })

local group = vim.api.nvim_create_augroup("Statusline", { clear = true })

vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
  group = group,
  desc = "Activate statusline on focus",
  callback = function()
    if vim.bo.buftype ~= "" then
      return
    end
    if vim.api.nvim_win_get_config(0).relative ~= "" then
      return
    end
    vim.opt_local.statusline = "%!v:lua.Statusline.active()"
    vim.cmd("redrawstatus")
  end,
})

vim.api.nvim_create_autocmd({ "WinLeave", "BufLeave" }, {
  group = group,
  desc = "Deactivate statusline when unfocused",
  callback = function()
    if vim.bo.buftype ~= "" then
      return
    end
    if vim.api.nvim_win_get_config(0).relative ~= "" then
      return
    end
    vim.opt_local.statusline = "%!v:lua.Statusline.inactive()"
  end,
})
