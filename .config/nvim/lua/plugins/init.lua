return {
  {
    "lukas-reineke/indent-blankline.nvim",
    event = "BufReadPre",
    config = true,
  },
  -- active indent guide and indent text objects
  {
    "echasnovski/mini.indentscope",
    version = false, -- wait till new 0.7.0 release to put it back on semver
    event = "BufReadPre",
    opts = {
      -- symbol = "▏",
      symbol = "│",
      options = { try_as_border = true },
    },
    config = function(_, opts)
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "help", "alpha", "dashboard", "neo-tree", "Trouble", "lazy", "mason" },
        callback = function()
          vim.b.miniindentscope_disable = true
        end,
      })
      require("mini.indentscope").setup(opts)
    end,
  },
  {
    "stevearc/dressing.nvim",
    event = "VeryLazy",
    config = true,
  },
  -- noicer ui
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    opts = {
      -- lsp = {
      -- 	override = {
      -- 		["vim.lsp.util.convert_input_to_markdown_lines"] = true,
      -- 		["vim.lsp.util.stylize_markdown"] = true,
      -- 	},
      -- },
      presets = {
        bottom_search = true,
        command_palette = true,
        long_message_to_split = true,
      },
    },
    -- stylua: ignore
    keys = {
      {
        "<S-Enter>",
        function() require("noice").redirect(vim.fn.getcmdline()) end,
        mode = "c",
        desc =
        "Redirect Cmdline"
      },
      {
        "<leader>snl",
        function() require("noice").cmd("last") end,
        desc =
        "Noice Last Message"
      },
      {
        "<leader>snh",
        function() require("noice").cmd("history") end,
        desc =
        "Noice History"
      },
      { "<leader>sna", function() require("noice").cmd("all") end, desc = "Noice All" },
      {
        "<c-f>",
        function() if not require("noice.lsp").scroll(4) then return "<c-f>" end end,
        silent = true,
        expr = true,
        desc =
        "Scroll forward"
      },
      {
        "<c-b>",
        function() if not require("noice.lsp").scroll(-4) then return "<c-b>" end end,
        silent = true,
        expr = true,
        desc =
        "Scroll backward"
      },
    },
  },
  -- better vim.notify
  {
    "rcarriga/nvim-notify",
    -- keys = {
    --   {
    --     "<leader>un",
    --     function()
    --       require("notify").dismiss({ silent = true, pending = true })
    --     end,
    --     desc = "Delete all Notifications",
    --   },
    -- },
    opts = {
      timeout = 3000,
      max_height = function()
        return math.floor(vim.o.lines * 0.75)
      end,
      max_width = function()
        return math.floor(vim.o.columns * 0.75)
      end,
      -- background_colour = "#000000",
    },
  },
  --- transparency
  {
    "xiyaowong/transparent.nvim",
    cmd = "TransparentEnable",
    config = true,
  },

  -- Dead simple plugin to center the currently focused buffer to the middle of the screen.
  { "shortcuts/no-neck-pain.nvim", version = "*", cmd = { "NoNeckPain" } },
  -- zen-mode
  -- {
  -- 	"folke/zen-mode.nvim",
  -- 	cmd = "ZenMode",
  -- 	config = true,
  -- },

  -- auto resize windows
  {
    "beauwilliams/focus.nvim",
    cmd = { "FocusEnable", "FocusMaxOrEqual" },
    module = "focus",
    config = function()
      require("focus").setup({ hybridnumber = true, excluded_filetypes = { "toggleterm", "NvimTree" } })
    end,
  },

  -- Better Netrw
  -- {
  -- 	"tpope/vim-vinegar",
  -- 	event = "VeryLazy",
  -- },
  -- A vim-vinegar like file explorer that lets you edit your filesystem like a normal Neovim buffer.
  {
    "stevearc/oil.nvim",
    config = function()
      require("oil").setup({
        -- Restore window options to previous values when leaving an oil buffer
        restore_win_options = true,
        -- Skip the confirmation popup for simple operations
        skip_confirm_for_simple_edits = false,
        view_options = {
          -- Show files and directories that start with "."
          show_hidden = true,
        },
      })
    end,
    keys = {
      { "-", "<cmd>lua require('oil').open()<CR>", mode = "n", desc = "Open parent directory" },
    },
  },
  {
    "tpope/vim-fugitive",
    -- cmd = {"Git", "Gwrite"},
    event = "VeryLazy",
    dependencies = { "tpope/vim-rhubarb" },
  },
  {
    "pwntester/octo.nvim",
    cmd = "Octo",
    config = true,
  },
  {
    "pappasam/nvim-repl",
    cmd = "Repl",
    init = function()
      vim.cmd([[
  let g:repl_filetype_commands = { 'python': 'ipython --no-autoindent', 'r': 'radian' }
      ]])
    end,
    keys = {
      { "<leader>rt", "<cmd>ReplToggle<CR>",  desc = "Toggle REPL" },
      { "<leader>rc", "<cmd>ReplRunCell<CR>", desc = "Run Cell" },
      { "<leader>rr", "<Plug>ReplSendLine",   mode = "n",          desc = "Run Cell" },
      { "<leader>rr", "<Plug>ReplSendVisual", mode = "v",          desc = "RunSendVisual" },
    },
  },
}
