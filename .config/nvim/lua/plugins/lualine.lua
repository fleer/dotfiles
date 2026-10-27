vim.pack.add(
  { "https://github.com/nvim-lualine/lualine.nvim", "https://github.com/nickjvandyke/opencode.nvim" },
  { confirm = false }
)

-- Color table for highlights
local colors = {
  bg = "#202328",
  fg = "#bbc2cf",
  yellow = "#ECBE7B",
  cyan = "#008080",
  darkblue = "#081633",
  green = "#98be65",
  orange = "#FF8800",
  violet = "#a9a1e1",
  magenta = "#c678dd",
  blue = "#51afef",
  red = "#ec5f67",
}

local function lsp_client(msg)
  msg = msg or ""
  local buf_clients = vim.lsp.get_clients()
  if next(buf_clients) == nil then
    if type(msg) == "boolean" or #msg == 0 then
      return ""
    end
    return msg
  end

  local buf_ft = vim.bo.filetype
  local buf_client_names = {}

  -- add client
  for _, client in pairs(buf_clients) do
    if client.name ~= "null-ls" then
      table.insert(buf_client_names, client.name)
    end
  end

  -- add formatter
  local formatters = require("plugins.lsp.format")
  local supported_formatters = formatters.list_registered(buf_ft)
  vim.list_extend(buf_client_names, supported_formatters)

  -- add linter
  local linters = require("plugins.lsp.null-ls.linters")
  local supported_linters = linters.list_registered(buf_ft)
  vim.list_extend(buf_client_names, supported_linters)

  -- add hover
  local hovers = require("plugins.lsp.null-ls.hovers")
  local supported_hovers = hovers.list_registered(buf_ft)
  vim.list_extend(buf_client_names, supported_hovers)

  -- Remove duplicates as some clients are formatter and linter
  local hash = {}
  local res_buf_client_names = {}

  for _, v in ipairs(buf_client_names) do
    if not hash[v] then
      res_buf_client_names[#res_buf_client_names + 1] = v -- you could print here instead of saving to result table if you wanted
      hash[v] = true
    end
  end
  return "[" .. table.concat(res_buf_client_names, ", ") .. "]"
end

local icons = require("config.icons")

require("lualine").setup({
  options = {
    theme = "auto",
    globalstatus = true,
    disabled_filetypes = { statusline = { "dashboard", "alpha" } },
  },
  extensions = { "fugitive", "oil", "mason", "nvim-dap-ui", "toggleterm", "trouble" },
  sections = {
    -- lualine_a = { "mode" },
    -- Add the macro recording status in the mode section
    lualine_a = {
      function()
        local reg = vim.fn.reg_recording()
        -- If a macro is being recorded, show "Recording @<register>"
        if reg ~= "" then
          return "Recording @" .. reg
        else
          -- Get the full mode name using nvim_get_mode()
          local mode = vim.api.nvim_get_mode().mode
          local mode_map = {
            n = "NORMAL",
            i = "INSERT",
            v = "VISUAL",
            V = "V-LINE",
            ["^V"] = "V-BLOCK",
            c = "COMMAND",
            R = "REPLACE",
            s = "SELECT",
            S = "S-LINE",
            ["^S"] = "S-BLOCK",
            t = "TERMINAL",
          }

          -- Return the full mode name
          return mode_map[mode] or mode:upper()
        end
      end,
    },
    lualine_b = { "branch" },
    lualine_c = {
      {
        "diagnostics",
        symbols = {
          error = icons.diagnostics.Error,
          warn = icons.diagnostics.Warning,
          info = icons.diagnostics.Information,
          hint = icons.diagnostics.Hint,
        },
      },
      { "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
      { "filename", path = 1, symbols = { modified = "  ", readonly = "", unnamed = "" } },
    },
    lualine_x = {
      {
        "diff",
        symbols = {
          added = icons.git.added,
          modified = icons.git.modified,
          removed = icons.git.removed,
        },
      },
    },
    lualine_y = {
      {
        -- lsp_client,
        "lsp_status",
        icon = "",
        -- color = { fg = colors.violet, gui = "bold" },
        -- color = fg("Constant"),
      },
    },
    lualine_z = {
      -- Show the currently connected server and its status
      { require("opencode").statusline },
      { "progress", separator = "", padding = { left = 1, right = 0 } },
      { "location", padding = { left = 0, right = 1 } },
    },
  },
})
