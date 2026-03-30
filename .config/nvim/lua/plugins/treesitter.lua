vim.pack.add({
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", name = "nvim-treesitter", version = "main" },
  {
    src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
    name = "nvim-treesitter-textobjects",
    version = "main",
  },
  { src = "https://github.com/HiPhish/rainbow-delimiters.nvim", name = "rainbow-delimiters" },
  -- Enable semantic highlight to highlight arguments definitions and usages,
  -- asynchronously, using Treesitter
  { src = "https://github.com/m-demare/hlargs.nvim", name = "hlargs" },
}, { confirm = false, load = true })

local packages = vim
  .iter(require("config.languages"))
  :map(function(server)
    return server.treesitter
  end)
  :filter(function(server)
    return server
  end)
  :flatten()
  :totable()
require("nvim-treesitter.config").setup({
  modules = {},
  ensure_installed = packages,
  auto_install = true,
  highlight = { enable = true },
  sync_install = false,
  ignore_install = {},
  textobjects = {
    select = {
      enable = true,
      lookahead = true,
      keymaps = {
        ["af"] = "@function.outer",
        ["if"] = "@function.inner",
        ["ac"] = "@class.outer",
        ["ic"] = "@class.inner",
        ["al"] = "@loop.outer",
        ["il"] = "@loop.inner",
        ["ib"] = "@block.inner",
        ["ab"] = "@block.outer",
        ["as"] = "@statement.outer",
        ["ad"] = "@conditional.outer",
        ["id"] = "@conditional.inner",
        ["a/"] = "@comment.outer",
      },
    },
    move = {
      enable = true,
      goto_next_start = {
        ["]c"] = "@class.outer",
        ["]f"] = "@function.outer",
      },
      goto_next_end = {
        ["]C"] = "@class.outer",
        ["]F"] = "@function.outer",
      },
      goto_previous_start = {
        ["[c"] = "@class.outer",
        ["[f"] = "@function.outer",
      },
      goto_previous_end = {
        ["[C"] = "@class.outer",
        ["[F"] = "@function.outer",
      },
    },
  },
})

require("rainbow-delimiters.setup").setup({
  strategy = {
    [""] = "rainbow-delimiters.strategy.global",
    commonlisp = "rainbow-delimiters.strategy.local",
  },
  query = {
    [""] = "rainbow-delimiters",
    latex = "rainbow-blocks",
  },
  highlight = {
    "RainbowDelimiterRed",
    "RainbowDelimiterYellow",
    "RainbowDelimiterBlue",
    "RainbowDelimiterOrange",
    "RainbowDelimiterGreen",
    "RainbowDelimiterViolet",
    "RainbowDelimiterCyan",
  },
  blacklist = {
    "oil",
    "fugitive",
    "toggleterm",
    "TelescopePrompt",
    "TelescopeResults",
    "gitcommit",
    "qf",
    "iron",
    "mason",
    "mason_backdrop",
    "env",
    "zsh",
    "nvim-pack",
  },
})

require("hlargs").setup({
  color = "#ef9062",
  excluded_filetypes = {
    "lua",
    "rust",
    "typescript",
    "typescriptreact",
    "javascript",
    "javascriptreact",
  },
})

-- Consolidated FileType autocmd for treesitter features
vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    local ft = vim.bo.filetype
    local lang = vim.treesitter.language.get_lang(ft)

    if not lang or not vim.treesitter.language.add(lang) then
      return
    end

    vim.treesitter.start()

    -- Set folding if available
    if vim.treesitter.query.get(lang, "folds") then
      vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
    end

    -- Set indentation if available (overrides traditional indent)
    if vim.treesitter.query.get(lang, "indents") then
      vim.bo.indentexpr = "nvim_treesitter#indent()"
    end
  end,
})
