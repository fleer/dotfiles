--[[
lvim is the global options object

Linters should be
filled in as strings with either
a global executable or a path to
an executable
]]
-- THESE ARE EXAMPLE CONFIGS FEEL FREE TO CHANGE TO WHATEVER YOU WANT

-- general
lvim.log.level = "warn"
lvim.format_on_save = true
lvim.colorscheme = "onedarker"

-- keymappings [view all the defaults by pressing <leader>Lk]
lvim.leader = "\\"
-- add your own keymapping
lvim.keys.normal_mode["<C-s>"] = ":w<cr>"
-- unmap a default keymapping
-- lvim.keys.normal_mode["<C-Up>"] = false
-- edit a default keymapping
-- lvim.keys.normal_mode["<C-q>"] = ":q<cr>"

-- Change Telescope navigation to use j and k for navigation and n and p for history in both input and normal mode.
-- we use protected-mode (pcall) just in case the plugin wasn't loaded yet.
-- local _, actions = pcall(require, "telescope.actions")
-- lvim.builtin.telescope.defaults.mappings = {
--   -- for input mode
--   i = {
--     ["<C-j>"] = actions.move_selection_next,
--     ["<C-k>"] = actions.move_selection_previous,
--     ["<C-n>"] = actions.cycle_history_next,
--     ["<C-p>"] = actions.cycle_history_prev,
--   },
--   -- for normal mode
--   n = {
--     ["<C-j>"] = actions.move_selection_next,
--     ["<C-k>"] = actions.move_selection_previous,
--   },
-- }

-- Use which-key to add extra bindings with the leader-key prefix
lvim.builtin.which_key.mappings["f"] = { 
  name = "+Telescope",
  p = { "<cmd>Telescope projects<CR>", "Projects" },
  f = { "<cmd>Telescope find_files<CR>", "Find Files" },
  g = { "<cmd>Telescope live_grep<CR>", "Live Grep" },
  b = { "<cmd>Telescope buffers<CR>", "Buffer List" },
  s = { "<cmd>Telescope lsp_document_symbols<CR>", "Document Symbols" },
}
-- lvim.builtin.which_key.mappings["t"] = {
--   name = "+Trouble",
--   r = { "<cmd>Trouble lsp_references<cr>", "References" },
--   f = { "<cmd>Trouble lsp_definitions<cr>", "Definitions" },
--   d = { "<cmd>Trouble lsp_document_diagnostics<cr>", "Diagnostics" },
--   q = { "<cmd>Trouble quickfix<cr>", "QuickFix" },
--   l = { "<cmd>Trouble loclist<cr>", "LocationList" },
--   w = { "<cmd>Trouble lsp_workspace_diagnostics<cr>", "Diagnostics" },
-- }

-- TODO: User Config for predefined plugins
-- After changing plugin config exit and reopen LunarVim, Run :PackerInstall :PackerCompile
lvim.builtin.dashboard.active = true
lvim.builtin.terminal.active = true
lvim.builtin.nvimtree.setup.view.side = "left"
lvim.builtin.nvimtree.show_icons.git = 0

-- if you don't want all the parsers change this to a table of the ones you want
lvim.builtin.treesitter.ensure_installed = {
  "bash",
  "c",
  "javascript",
  "json",
  "lua",
  "python",
  "typescript",
  "css",
  "rust",
  "java",
  "yaml",
}

lvim.builtin.treesitter.ignore_install = { "haskell" }
lvim.builtin.treesitter.highlight.enabled = true

-- generic LSP settings

-- ---@usage disable automatic installation of servers
-- lvim.lsp.automatic_servers_installation = false

-- ---@usage Select which servers should be configured manually. Requires `:LvimCacheRest` to take effect.
-- See the full default list `:lua print(vim.inspect(lvim.lsp.override))`
-- vim.list_extend(lvim.lsp.override, { "pyright" })

-- ---@usage setup a server -- see: https://www.lunarvim.org/languages/#overriding-the-default-configuration
-- local opts = {} -- check the lspconfig documentation for a list of all possible options
-- require("lvim.lsp.manager").setup("pylsp", opts)

-- you can set a custom on_attach function that will be used for all the language servers
-- See <https://github.com/neovim/nvim-lspconfig#keybindings-and-completion>
-- lvim.lsp.on_attach_callback = function(client, bufnr)
--   local function buf_set_option(...)
--     vim.api.nvim_buf_set_option(bufnr, ...)
--   end
--   --Enable completion triggered by <c-x><c-o>
--   buf_set_option("omnifunc", "v:lua.vim.lsp.omnifunc")
-- end
-- you can overwrite the null_ls setup table (useful for setting the root_dir function)
-- lvim.lsp.null_ls.setup = {
--   root_dir = require("lspconfig").util.root_pattern("Makefile", ".git", "node_modules"),
-- }
-- or if you need something more advanced
-- lvim.lsp.null_ls.setup.root_dir = function(fname)
--   if vim.bo.filetype == "javascript" then
--     return require("lspconfig/util").root_pattern("Makefile", ".git", "node_modules")(fname)
--       or require("lspconfig/util").path.dirname(fname)
--   elseif vim.bo.filetype == "php" then
--     return require("lspconfig/util").root_pattern("Makefile", ".git", "composer.json")(fname) or vim.fn.getcwd()
--   else
--     return require("lspconfig/util").root_pattern("Makefile", ".git")(fname) or require("lspconfig/util").path.dirname(fname)
--   end
-- end

-- -- set a formatter, this will override the language server formatting capabilities (if it exists)
-- local formatters = require "lvim.lsp.null-ls.formatters"
-- formatters.setup {
--   { exe = "black", filetypes = { "python" } },
--   { exe = "isort", filetypes = { "python" } },
--   {
--     exe = "prettier",
--     ---@usage arguments to pass to the formatter
--     -- these cannot contain whitespaces, options such as `--line-width 80` become either `{'--line-width', '80'}` or `{'--line-width=80'}`
--     args = { "--print-with", "100" },
--     ---@usage specify which filetypes to enable. By default a providers will attach to all the filetypes it supports.
--     filetypes = { "typescript", "typescriptreact" },
--   },
-- }

-- -- set additional linters
-- local linters = require "lvim.lsp.null-ls.linters"
-- linters.setup {
--   { exe = "flake8", filetypes = { "python" } },
--   {
--     exe = "shellcheck",
--     ---@usage arguments to pass to the formatter
--     -- these cannot contain whitespaces, options such as `--line-width 80` become either `{'--line-width', '80'}` or `{'--line-width=80'}`
--     args = { "--severity", "warning" },
--   },
--   {
--     exe = "codespell",
--     ---@usage specify which filetypes to enable. By default a providers will attach to all the filetypes it supports.
--     filetypes = { "javascript", "python" },
--   },
-- }

-- Additional Plugins
lvim.plugins = {
    {"folke/tokyonight.nvim"},

    { -- repeat plugin maps with "."
      'tpope/vim-repeat'
    },

    {
      'pwntester/octo.nvim',
      config = function()
        require('octo').setup{}
      end
    },

    { 'tpope/vim-fugitive' },
    -- git diff in a single tabpage
    {
      "sindrets/diffview.nvim",
      event = "BufRead",
    },
    {
      'folke/todo-comments.nvim',
      requires = "nvim-lua/plenary.nvim",
      config = function()
        require("todo-comments").setup {
        -- your configuration comes here
        -- or leave it empty to use the default settings
        -- refer to the configuration section below
        }

        vim.api.nvim_set_keymap(
            'n',
            '<leader>ft',
            '<cmd>:TodoTelescope<cr>',
            {noremap = true, silent = true}
        )
      end
    },
    {
      --[[
      Surround.vim is all about 'surroundings': parentheses, brackets, quotes, XML tags, and more.
      The plugin provides mappings to easily delete, change and add such surroundings in pairs.
      It's easiest to explain with examples. Press cs"' inside
       Hello world!"
      to change it to
       'Hello world!'
      Now press cs'<q> to change it to
       <q>Hello world!</q>
      ]]--
      'tpope/vim-surround'
    },
    {
      -- Vim plugin that provides additional text objects
      -- To change the text in the next pair of parentheses, use the cin) command
      'wellle/targets.vim'
    },
    {
      --[[
        Usage example for the base features
        <cursor>Lorem ipsum dolor sit amet.
        Type <Leader><Leader>w(<Plug>(easymotion-w)) to trigger the word motion w.
        When the motion is triggered, the text is updated (no braces are actually
        added, the text is highlighted in red by default):

        <cursor>Lorem {a}psum {b}olor {c}it {d}met.
        Press c to jump to the beginning of the word 'sit\:

        Lorem ipsum dolor <cursor>sit amet.
        Similarly, if you're looking for an 'o', you can use the f motion. Type
        <Leader><Leader>fo, and all 'o' characters are highlighted:

        <cursor>L{a}rem ipsum d{b}l{c}r sit amet.
        Press b to jump to the second 'o':

        Lorem ipsum d<cursor>olor sit amet.
      --]]
      'easymotion/vim-easymotion'
    },
    {
      -- Quick navigation through quickfix list
      'tpope/vim-unimpaired'
    },
    {
      -- Multi Cursor
      'mg979/vim-visual-multi'
    },
    {
      -- An always-on highlight for a unique character in every word on a line to help you use f, F and family.
      'unblevable/quick-scope',
      config = function()
        -- Trigger a highlight in the appropriate direction only when pressing these keys:
        vim.g.qs_highlight_on_keys = {'f', 'F', 't', 'T'}
      end
    },

    {
      'kkoomen/vim-doge',
      run = ':call doge#install()',
      config = function()
        vim.g.doge_doc_standard_python = 'google'
      end
    },


    { -- Vimwiki
    'vimwiki/vimwiki',
    config = function()
      -- Only files in vimwiki folder are seen as vimwiki
      -- vim.g.vimwiki_ext2syntax = {}


      -- Ignore markdown files
      vim.g.vimwiki_global_ext = 0
      vim.g.vimwiki_auto_header = 1
      vim.g.vimwiki_markdown_link_ext = 1

      vim.cmd[[
        let g:vimwiki_list = [{'path': '~/vimwiki',
                              \ 'syntax': 'markdown', 'ext': '.md',
                              \ 'nested_syntaxes': {'python': 'python', 'c++': 'cpp', 'js':'javascript', 'html':'html', 'bash':'bash', 'yaml':'yaml', 'dockerfile':'dockerfile'},
                              \ 'links_space_char': '_'}]
        "pretty links
        hi VimwikiLink term=underline ctermfg=cyan guifg=cyan gui=underline

        " Spellcheck for vimwiki
        au BufNewFile,BufRead *.wiki set spell

        " Autochange dir for vimwiki do enable denite search
        au BufNewFile,BufRead *.vimwiki set autochdir

        au BufRead,BufNewFile *.wiki set filetype=vimwiki
      ]]

    end
    },
    {
      'ntpeters/vim-better-whitespace',
      config = function()
        -- <leader>y - Automatically remove trailing whitespace
        vim.api.nvim_set_keymap(
            'n',
            '<leader>y',
            '<cmd>:StripWhitespace<cr>',
            {noremap = true, silent = true}
        )
      end

   },
   {
     "kevinhwang91/rnvimr",
       cmd = "RnvimrToggle",
       config = function()
         vim.g.rnvimr_draw_border = 1
         vim.g.rnvimr_pick_enable = 1
         vim.g.rnvimr_bw_enable = 1
         end
   },
   {
    --Improved AnsiEsc.vim
    'powerman/vim-plugin-AnsiEsc'
   },

  -- ============================================================================ "
  -- ===                                 Unicode.                             === "
  -- ============================================================================ "
  {
      'chrisbra/unicode.vim',
      config = function()
        vim.g.Unicode_ShowPreviewWindow = 1
        vim.api.nvim_set_keymap(
            'n',
            'ga',
            '<Plug>(UnicodeGA)',
            {noremap = true, silent = true}
        )
        vim.api.nvim_set_keymap(
            'n',
            '<leader>fu',
            '<Plug>(UnicodeFuzzy)',
            {noremap = true, silent = true}
        )
      end
   },


  -- ============================================================================ "
  -- ===                                 Pandoc.                              === "
  -- ============================================================================ "
  {
    'vim-pandoc/vim-pandoc',
    requires = {
      'vim-pandoc/vim-pandoc-syntax'
    },
    config = function()

      -- Command for creating reveal.js slides
      -- If you want your lists to display incrementally (one item at a time), use the -i option."
      -- With all HTML slide formats, the --self-contained option can be used to produce a single file that contains all of the data necessary to display the slide show, including linked scripts, stylesheets, images, and videos.

      vim.cmd[[
        let g:pandoc#filetypes#handled = ["pandoc", "markdown"]
        let g:pandoc#filetypes#pandoc_markdown = 0
        :command! CreateSlides Pandoc revealjs -s --mathjax -V theme=white -V revealjs-url=https://unpkg.com/reveal.js@3.9.2/
        :command! CreateSlidesProd Pandoc revealjs -s --mathjax --self-contained -V theme=white -V revealjs-url=https://unpkg.com/reveal.js@3.9.2/
        ":command CreateSlides Pandoc slidy -s --mathjax
      ]]
    end
  },
  { --  Show CSS Colors
    'ap/vim-css-color'
  },
  {
    'rafamadriz/neon',
  },
  {
    'mhartington/oceanic-next'
  },
  {
    'NLKNguyen/papercolor-theme'
  },
  {
    'haishanh/night-owl.vim'
  },
  {
    'morhetz/gruvbox'
  },
  {
    'safv12/andromeda.vim'
  },
  {
    'phanviet/vim-monokai-pro'
  },
  {
    'dracula/vim',
    as = 'dracula',
    config = function()
      -- vim.api.nvim_command([[
      --   augroup DraculaOverrides
      --       autocmd!
      --       autocmd ColorScheme dracula highlight DraculaBoundary guibg=none
      --       autocmd ColorScheme dracula highlight DraculaDiffDelete ctermbg=none guibg=none
      --       autocmd ColorScheme dracula highlight DraculaComment cterm=italic gui=italic
      --       autocmd User PlugLoaded ++nested colorscheme dracula
      --   augroup end
      -- ]])
    end
  }

    -- {
    --   "folke/trouble.nvim",
    --   cmd = "TroubleToggle",
    -- },

}

-- Autocommands (https://neovim.io/doc/user/autocmd.html)
-- lvim.autocommands.custom_groups = {
--   { "BufWinEnter", "*.lua", "setlocal ts=8 sw=8" },
-- }
