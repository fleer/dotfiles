-- ============================================================================ "
-- ===                            Load Packer                               === "
-- ============================================================================ "

local M = {}

function M.setup()
  -- Indicate first time installation
  local packer_bootstrap = false

  -- packer.nvim configuration
  local conf = {
    max_jobs = 4, -- Limit the number of simultaneous jobs. nil means no limit
    git = {
      clone_timeout = 300, -- 5 mins
    },
    profile = {
      enable = true,
      threshold = 1, -- the amount in ms that a plugins load time must be over for it to be included in the profile
    },

    display = {
      open_fn = function()
        return require("packer.util").float { border = "rounded" }
      end,
    },
  }

  -- Check if packer.nvim is installed
  -- Run PackerCompile if there are changes in this file
  local function packer_init()
    local fn = vim.fn
    local install_path = fn.stdpath "data" .. "/site/pack/packer/start/packer.nvim"
    if fn.empty(fn.glob(install_path)) > 0 then
      packer_bootstrap = fn.system {
        "git",
        "clone",
        "--depth",
        "1",
        "https://github.com/wbthomason/packer.nvim",
        install_path,
      }
      vim.cmd [[packadd packer.nvim]]
    end
    vim.cmd "autocmd BufWritePost plugins.lua source <afile> | PackerCompile"
  end

  -- ============================================================================ "
  -- ===                              Plugins                                 === "
  -- ============================================================================ "

  local function plugins(use)


    -- Packer can manage itself
    use 'wbthomason/packer.nvim'

    -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    -- ━━━━━━━━━━━━━━❰ Misc ❱━━━━━━━━━━━━━━━━━━━━━━━━━━━ --

    --            Improve Start-UP time
    use { -- Speed up loading Lua modules in Neovim to improve startup time.
      'lewis6991/impatient.nvim'
    }

    use { --  Easily speed up your neovim startup time!. A faster version of filetype.vim
      'nathom/filetype.nvim'
    }

    use { "nvim-lua/plenary.nvim", module = "plenary" }

    use { -- lua `fork` of vim-web-devicons for neovim
      'kyazdani42/nvim-web-devicons',
      config = function() require('nvim-web-devicons') end
    }

    -- Notification
    use {
      "rcarriga/nvim-notify",
      event = "VimEnter",
      config = function()
        vim.notify = require "notify"
      end,
    }

    use { -- repeat plugin maps with "."
      'tpope/vim-repeat'
    }

    -- Better Netrw
    use { "tpope/vim-vinegar" }

    -- use { -- Indent Guides
    --   'lukas-reineke/indent-blankline.nvim',
    --   config = function()
    --     vim.opt.list = true
    --     vim.opt.listchars:append("eol:↴")

    --     require("indent_blankline").setup {
    --         show_end_of_line = false,
    --     }
    --   end
    -- }

    use { --Toggle terminal with ctrl-t
      "akinsho/toggleterm.nvim",
      tag = '*',
      config = function()
        require('config.toggleterm').setup()
      end
    }

    use {'hkupty/iron.nvim',
      config = function()
        require('config.iron').setup()
      end
    }


    -- WhichKey
    use {
      "folke/which-key.nvim",
      event = "VimEnter",
      config = function()
        require("config.whichkey").setup()
      end,
    }

    use {
      'folke/todo-comments.nvim',
      config = function()
        -- require("config.todocomments").setup { }
        require("todo-comments").setup {}
      end,
      cmd = { "TodoQuickfix", "TodoTrouble", "TodoTelescope" },
    }

    ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    ---- ━━━━━━━━━━━━━━━━━❰ Editing ❱━━━━━━━━━━━━━━━━━━━━━ --

    -- Better Comment
    use {
      "numToStr/Comment.nvim",
      keys = { "gc", "gcc", "gbc" },
      config = function()
        require("config.comment").setup()
      end,
    }

    -- use {
    --   -- Use gcc to comment out a line (takes a count),
    --   -- gc to comment out the target of a motion (for example,
    --   -- gcap to comment out a paragraph), gc in visual mode to comment out the selection,
    --   -- and gc in operator pending mode to target a comment.
    --   'tpope/vim-commentary'
    -- }

    use {
      --[[
      Surround.vim is all about 'surroundings': parentheses, brackets, quotes, XML tags, and more.
      The plugin provides mappings to easily delete, change and add such surroundings in pairs.
      It's easiest to explain with examples. Press cs"' inside
       Hello world!"
      to change it to
       'Hello world!'
      Now press cs'<q> to change it to
       <q>Hello world!</q>
      ]] --
      'tpope/vim-surround', event = "InsertEnter"
    }

    use {
      -- Vim plugin that provides additional text objects
      -- To change the text in the next pair of parentheses, use the cin) command
      'wellle/targets.vim', event = "CursorMoved"
    }

    use {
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
    }
    use { "andymass/vim-matchup", event = "CursorMoved" }

    use {
      -- Quick navigation through quickfix list
      'tpope/vim-unimpaired'
    }

    use {
      -- Multi Cursor
      'mg979/vim-visual-multi'
    }

    use {
      -- An always-on highlight for a unique character in every word on a line to help you use f, F and family.
      'unblevable/quick-scope',
      config = function()
        -- Trigger a highlight in the appropriate direction only when pressing these keys:
        vim.g.qs_highlight_on_keys = { 'f', 'F', 't', 'T' }
      end
    }

    -- Buffer
    use { "kazhala/close-buffers.nvim", cmd = { "BDelete", "BWipeout" } }

    -- Better Marks and Bookmarks
    use { "chentoast/marks.nvim",
      event = "BufReadPre",
      config = function()
        require("marks").setup {}
      end,
    }

    ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━❰ LSP & Tree Sitter❱━━━ --
    --
    use {
      'nvim-treesitter/nvim-treesitter',
      opt = true,
      event = "BufRead",
      run = ':TSUpdate',
      config = function()
        require 'config.treesitter'.setup()
      end,

      requires = {
        { "nvim-treesitter/nvim-treesitter-textobjects", event = "BufReadPre" },
        { "windwp/nvim-ts-autotag", event = "InsertEnter" },
        { "JoosepAlviste/nvim-ts-context-commentstring", event = "BufReadPre" },
        { "p00f/nvim-ts-rainbow", event = "BufReadPre" },
        { "RRethy/nvim-treesitter-textsubjects", event = "BufReadPre" },
        { "nvim-treesitter/playground", cmd = { "TSPlaygroundToggle" } },
        -- Enable semantic highlight to highlight arguments definitions and usages,
        -- asynchronously, using Treesitter
        {
          "m-demare/hlargs.nvim",
          config = function()
            require("config.hlargs").setup()
          end,
          disable = false,
        },
      },
    }


    -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    -- ━━━━━━━━━━━━━━━━━❰ telescope ❱━━━━━━━━━━━━━━━━━━━ --

    use { -- Find, Filter, Preview, Pick. All lua, all the time.
      'nvim-telescope/telescope.nvim',
      opt = true,
      config = function()
        require("config.telescope").setup()
      end,
      cmd = { "Telescope" },
      module = { "telescope", "telescope.builtin" },
      wants = {
        "plenary.nvim",
        "popup.nvim",
        "telescope-fzf-native.nvim",
        "telescope-smart-history.nvim",
        "telescope-project.nvim",
        "aerial.nvim",
        "telescope-file-browser.nvim",
        -- "project.nvim",
      },
      requires = {
        { 'nvim-lua/popup.nvim' },
        { 'nvim-lua/plenary.nvim' },
        { 'nvim-telescope/telescope-fzf-native.nvim', run = 'make' }, -- FZF sorter for telescope written in c
        { "nvim-telescope/telescope-smart-history.nvim" },
        { 'nvim-telescope/telescope-project.nvim' },
     { "nvim-telescope/telescope-file-browser.nvim"},

        -- {
        --   "ahmedkhalf/project.nvim",
        --   config = function()
        --     require("config.project").setup()
        --   end,
        -- },
      },
    }

    use {
      "hrsh7th/nvim-cmp",
      event = "InsertEnter",
      opt = true,
      config = function()
        require("config.cmp").setup()
      end,
      wants = { "LuaSnip", "nvim-autopairs" },
      requires = {
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "hrsh7th/cmp-nvim-lua",
        "ray-x/cmp-treesitter",
        "hrsh7th/cmp-cmdline",
        "saadparwaiz1/cmp_luasnip",
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-nvim-lsp-signature-help",
        -- Completion for git commit messages
        "davidsierradz/cmp-conventionalcommits",
        -- "onsails/lspkind-nvim",
        -- "hrsh7th/cmp-calc",
        -- "f3fora/cmp-spell",
        -- "hrsh7th/cmp-emoji",
        {
          "L3MON4D3/LuaSnip",
          wants = "friendly-snippets",
          config = function()
            require("config.snip").setup()
          end,
        },
        "rafamadriz/friendly-snippets",
      },
    }

    -- Auto pairs
    use {
      "windwp/nvim-autopairs",
      wants = "nvim-treesitter",
      module = { "nvim-autopairs.completion.cmp", "nvim-autopairs" },
      config = function()
        require("config.autopairs").setup()
      end,
    }

    -- Auto tag
    use {
      "windwp/nvim-ts-autotag",
      wants = "nvim-treesitter",
      event = "InsertEnter",
      config = function()
        require("nvim-ts-autotag").setup { enable = true }
      end,
    }

    -- End wise
    use {
      "RRethy/nvim-treesitter-endwise",
      wants = "nvim-treesitter",
      event = "InsertEnter",
      disable = false,
    }

    -- LSP
    use {
      "neovim/nvim-lspconfig",
      opt = true,
      -- event = "VimEnter",
      event = { "BufReadPre" },
      wants = {
        -- "nvim-lsp-installer",
        "mason.nvim",
        "mason-lspconfig.nvim",
        "mason-tool-installer.nvim",
        "cmp-nvim-lsp",
        "neodev.nvim",
        "vim-illuminate",
        "null-ls.nvim",
        "schemastore.nvim",
        "typescript.nvim",
        "nvim-lsp-ts-utils",
        "nvim-navic",
        "inlay-hints.nvim",
      },
      config = function()
        require("config.lsp").setup()
      end,
      requires = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        "folke/neodev.nvim",
        "RRethy/vim-illuminate",
        "jose-elias-alvarez/null-ls.nvim",
        {
          "j-hui/fidget.nvim",
          config = function()
            require("fidget").setup {}
          end,
        },
        "b0o/schemastore.nvim",
        "jose-elias-alvarez/nvim-lsp-ts-utils",
        "jose-elias-alvarez/typescript.nvim",
        {
          "SmiteshP/nvim-navic",
          config = function()
            require("nvim-navic").setup {}
          end,
        },
        {
          "simrat39/inlay-hints.nvim",
          config = function()
            require("inlay-hints").setup()
          end,
        },
        -- Support for semantic tokens for Neovim is still under development.
        {
          "theHamsta/nvim-semantic-tokens",
          config = function()
            require("config.semantictokens").setup()
          end,
          disable = false,
        },
    },
    }

    -- lspsaga.nvim
    -- https://github.com/glepnir/lspsaga.nvim
    -- TODO: Define keymaps
    -- use {
    --   "tami5/lspsaga.nvim",
    --   cmd = { "Lspsaga" },
    --   config = function()
    --     require("config.lspsaga").setup()
    --   end,
    -- }
    ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    ---- ━━━━━━━━━━━━━━━━━❰ LaTEX ❱━━━━━━━━━━━━━━━━━━━━━━━━ --
    --use {
    --  'lervag/vimtex',
    --  config = function()
    --    vim.g.vimtex_view_method = 'zathura'
    --    vim.g.vimtex_fold_enabled = 1
    --    vim.g.vimtex_complete_close_braces = 1
    --    vim.g.vimtex_compiler_progname = 'nvr'
    --    vim.g.tex_flavor = 'latex'
    --  end
    --}

    ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    ---- ━━━━━━━━━━━━━━━━━❰ Python ❱━━━━━━━━━━━━━━━━━━━━━━ --
    use {
      'tmhedberg/SimpylFold',
      config = function()
        -- Preview docstring in fold text
        vim.g.SimpylFold_docstring_preview = 1
      end
    }

    ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    ---- ━━━━━━━━━━━━━━━━━❰ R ❱━━━━━━━━━━━━━━━━━━━━━━ --
    use {
      'jalvesaq/Nvim-R',
      branch = 'stable'
    }

    ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    ---- ━━━━━━━━━━━━━━━━━❰ julia ❱━━━━━━━━━━━━━━━━━━━━━━ --
    use {
      'JuliaEditorSupport/julia-vim'
    }

    ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    ---- ━━━━━━━━━━━━━━━━━❰ rust ❱━━━━━━━━━━━━━━━━━━━━━━ --
    -- To enable more of the features of rust-analyzer, such as inlay hints and more!
    use {
      'simrat39/rust-tools.nvim'
    }

    ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    ---- ━━━━━━━━━━━━━━━━━❰ Quarto ❱━━━━━━━━━━━━━━━━━━━━━━ --
    --[[ use { 'quarto-dev/quarto-nvim', ]]
    --[[   requires = {'neovim/nvim-lspconfig'}, ]]
    --[[   opt = true, ]]
    --[[   config = function() ]]
    --[[     require'quarto'.setup{ ]]
    --[[       closePreviewOnExit = true, -- close preview terminal on closing of qmd file buffer ]]
    --[[       diagnostics = { ]]
    --[[         enabled = true, -- enable diagnostics for embedded languages ]]
    --[[         languages = {'r', 'python', 'julia'} ]]
    --[[       } ]]
    --[[     } ]]
    --[[   end, ]]
    --[[   cmd = {"QuartoPreview"} ]]
    --[[ } ]]
    use({
       "quarto-dev/quarto-vim",
       requires = {
          {"vim-pandoc/vim-pandoc-syntax"},
       },
       ft = {"quarto"},
    })

    ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    ---- ━━━━━━━━━━━━━━━━━❰ testing ❱━━━━━━━━━━━━━━━━━━━━━━ --
    use {
      "nvim-neotest/neotest",
      opt = true,
      wants = {
        "plenary.nvim",
        "nvim-treesitter",
        "FixCursorHold.nvim",
        "neotest-python",
        "neotest-plenary",
        "neotest-go",
        "neotest-jest",
        "neotest-vim-test",
        "neotest-rust",
        "vim-test",
        "overseer.nvim",
      },
      requires = {
        "vim-test/vim-test",
        "nvim-lua/plenary.nvim",
        "nvim-treesitter/nvim-treesitter",
        "antoinemadec/FixCursorHold.nvim",
        "nvim-neotest/neotest-python",
        "nvim-neotest/neotest-plenary",
        "nvim-neotest/neotest-go",
        "haydenmeade/neotest-jest",
        "nvim-neotest/neotest-vim-test",
        "rouge8/neotest-rust",
      },
      module = { "neotest", "neotest.async" },
      cmd = {
        "TestNearest",
        "TestFile",
        "TestSuite",
        "TestLast",
        "TestVisit",
      },
      config = function()
        require("config.neotest").setup()
      end,
    }

    -- Debugging
    use {
      "mfussenegger/nvim-dap",
      opt = true,
      event = "BufReadPre",
      module = { "dap" },
      wants = { "nvim-dap-virtual-text", "dap-buddy.nvim", "nvim-dap-ui", "nvim-dap-python", "which-key.nvim" },
      requires = {
        "Pocco81/dap-buddy.nvim",
        "theHamsta/nvim-dap-virtual-text",
        "rcarriga/nvim-dap-ui",
        "mfussenegger/nvim-dap-python",
        "nvim-telescope/telescope-dap.nvim",
        { "leoluz/nvim-dap-go", module = "dap-go" },
        { "jbyuki/one-small-step-for-vimkind", module = "osv" },
      },
      config = function()
        require("config.dap").setup()
      end,
    }

    -- Task runner
    use {
      "stevearc/overseer.nvim",
      opt = true,
      cmd = {
        "OverseerToggle",
        "OverseerOpen",
        "OverseerRun",
        "OverseerBuild",
        "OverseerClose",
        "OverseerLoadBundle",
        "OverseerSaveBundle",
        "OverseerDeleteBundle",
        "OverseerRunCmd",
        "OverseerQuickAction",
        "OverseerTaskAction",
      },
      config = function()
        require("overseer").setup()
      end,
    }
        ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    ---- ━━━━━━━━━━━━━━━❰ folding ❱━━━━━━━━━━━━━━━━━━━━━━━ --

    -- use {
    --   "kevinhwang91/nvim-ufo",
    --   opt = true,
    --   event = { "BufReadPre" },
    --   wants = { "promise-async" },
    --   requires = "kevinhwang91/promise-async",
    --   config = function()
    --     require("ufo").setup {
    --       provider_selector = function(bufnr, filetype)
    --         return { "lsp", "treesitter", "indent" }
    --       end,
    --     }
    --     vim.keymap.set("n", "zR", require("ufo").openAllFolds)
    --     vim.keymap.set("n", "zM", require("ufo").closeAllFolds)
    --   endwq-- }

    ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━❰ git ❱━━━━━━━━━━━━━━━━ --

    use { -- Git signs written in pure lua
      'lewis6991/gitsigns.nvim',
      wants = "plenary.nvim",
      requires = { "nvim-lua/plenary.nvim" },
      -- tag = 'release', -- To use the latest release
      config = function()
        require('gitsigns').setup {
          signs                             = {
            add          = { hl = 'GitSignsAdd', text = '│', numhl = 'GitSignsAddNr', linehl = 'GitSignsAddLn' },
            change       = { hl = 'GitSignsChange', text = '│', numhl = 'GitSignsChangeNr', linehl = 'GitSignsChangeLn' },
            delete       = { hl = 'GitSignsDelete', text = '_', numhl = 'GitSignsDeleteNr', linehl = 'GitSignsDeleteLn' },
            topdelete    = { hl = 'GitSignsDelete', text = '‾', numhl = 'GitSignsDeleteNr', linehl = 'GitSignsDeleteLn' },
            changedelete = { hl = 'GitSignsChange', text = '~', numhl = 'GitSignsChangeNr', linehl = 'GitSignsChangeLn' },
          },
          signcolumn                        = true, -- Toggle with `:Gitsigns toggle_signs`
          numhl                             = false, -- Toggle with `:Gitsigns toggle_numhl`
          linehl                            = false, -- Toggle with `:Gitsigns toggle_linehl`
          word_diff                         = false, -- Toggle with `:Gitsigns toggle_word_diff`
          keymaps                           = {
            -- Default keymap options
            noremap = true,
          },
          watch_gitdir                      = {
            interval = 1000,
            follow_files = true
          },
          attach_to_untracked               = true,
          current_line_blame                = true, -- Toggle with `:Gitsigns toggle_current_line_blame`
          current_line_blame_opts           = {
            virt_text = true,
            virt_text_pos = 'eol', -- 'eol' | 'overlay' | 'right_align'
            delay = 1000,
          },
          current_line_blame_formatter_opts = {
            relative_time = false
          },
          sign_priority                     = 6,
          update_debounce                   = 100,
          status_formatter                  = nil, -- Use default
          max_file_length                   = 40000,
          preview_config                    = {
            -- Options passed to nvim_open_win
            border = 'single',
            style = 'minimal',
            relative = 'cursor',
            row = 0,
            col = 1
          },
          diff_opts                         = {
            internal = true, -- If vim.diff or luajit is present
          },
          yadm                              = {
            enable = false
          },
        }
      end
    }

    use {
      'pwntester/octo.nvim',
      config = function()
        require('octo').setup {}
      end
    }

    use {
      "tpope/vim-fugitive",
      -- cmd = { "Git", "GBrowse", "Gdiffsplit", "Gvdiffsplit" },
      requires = { "tpope/vim-rhubarb" },
      -- wants = { "vim-rhubarb" },
    }

    use {
      -- Better git diff view
      'sindrets/diffview.nvim',
      requires = { 'nvim-lua/plenary.nvim',
        'kyazdani42/nvim-web-devicons'
      },
      wants = "plenary.nvim",
    }






    ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    ---- ━━━━━━━━━━━━━━━━━❰ status/bufferline ❱━━━━━━━━━━━━━━━━━━━ --


    -- Status line
    use {
      "nvim-lualine/lualine.nvim",
      event = "VimEnter",
      after = "nvim-treesitter",
      config = function()
        require("config.lualine").setup()
      end,
      wants = "nvim-web-devicons",
    }

    -- Use nvim-navic to show current scope
    use {
      "SmiteshP/nvim-navic",
      requires = "neovim/nvim-lspconfig"
    }
    ----[===[
    --use { -- A neovim tabline plugin.
    --'romgrk/barbar.nvim',
    --config = [[ require('plugins/barbar_nvim') ]]
    --}
    ----]===]

    ---- use {
    ----   'kdheepak/tabline.nvim',
    ----   config = function()
    ----     require'tabline'.setup {
    ----       -- Defaults configuration options
    ----       enable = true,
    ----       options = {
    ----       -- If lualine is installed tabline will use separators configured in lualine by default.
    ----       -- These options can be used to override those settings.
    ----         section_separators = {'', ''},
    ----         component_separators = {'', ''},
    ----         max_bufferline_percent = 66, -- set to nil by default, and it uses vim.o.columns * 2/3
    ----         show_tabs_always = false, -- this shows tabs only when there are more than one tab or if the first tab is named
    ----         show_all_buffers = false, -- Ony shows visible buffers in sections aka tabs
    ----         show_devicons = true, -- this shows devicons in buffer section
    ----         show_bufnr = false, -- this appends [bufnr] to buffer section,
    ----         show_filename_only = true, -- shows base filename only instead of relative path in filename
    ----       }
    ----     }
    ----     vim.cmd[[
    ----       set guioptions-=e " Use showtabline in gui vim
    ----       set sessionoptions+=tabpages,globals " store tabpages and globals in session
    ----     ]]
    ----   end,
    ----   requires = { { 'hoob3rt/lualine.nvim', opt=true }, {'kyazdani42/nvim-web-devicons', opt = true} }
    ---- }

    -- Buffer line
    --
    use {
      "akinsho/nvim-bufferline.lua",
      event = "BufReadPre",
      wants = "nvim-web-devicons",
      config = function()
        require("config.bufferline").setup()
      end,
    }


    -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    -- ━━━━━━━━━━━━━━━━━❰ utilities ❱━━━━━━━━━━━━━━━━━━━━━━━━━━━ --

    -- Focus on one code region
    use {
      "hoschi/yode-nvim",
      cmd = { "YodeCreateSeditorFloating", "YodeFloatToMainWindow", "YodeCloneCurrentIntoFloat" },
      config = function()
        require("yode-nvim").setup {}
      end,
    }

    -- Legendary
    -- User CTRL-P to get available commands
    use {
      "mrjones2014/legendary.nvim",
      keys = { [[<C-p>]] },
      config = function()
        require("config.legendary").setup()
      end,
      requires = { "stevearc/dressing.nvim" },
    }

    use { -- Vimwiki
      'vimwiki/vimwiki',
      config = function()
        -- Only files in vimwiki folder are seen as vimwiki
        -- vim.g.vimwiki_ext2syntax = {}


        -- Ignore markdown files
        vim.g.vimwiki_global_ext = 0
        vim.g.vimwiki_auto_header = 1
        vim.g.vimwiki_markdown_link_ext = 1
        vim.g.vimwiki_list = { { path = '~/vimwiki',
          syntax = 'markdown',
          ext = '.md',
          nested_syntaxes = {
            python = 'python',
            js = 'javascript',
            html = 'html',
            bash = 'bash',
            yaml = 'yaml',
            dockerfile = 'dockerfile'
          },
          links_space_char = '_' } }
        vim.cmd [[
        "pretty links
        hi VimwikiLink term=underline ctermfg=cyan guifg=cyan gui=underline

        " Spellcheck for vimwiki
        au BufNewFile,BufRead *.wiki set spell

        " Autochange dir for vimwiki do enable denite search
        au BufNewFile,BufRead *.vimwiki set autochdir

        au BufRead,BufNewFile *.wiki set filetype=vimwiki
      ]]

      end
    }

    use { 'tools-life/taskwiki' }

    use {
      'kkoomen/vim-doge',
      run = ':call doge#install()',
      config = function()
        require("config.doge").setup()
      end,
      cmd = { "DogeGenerate", "DogeCreateDocStandard" },
      disable = false,
    }

    -- Code documentation
    -- TODO: configuration
    -- use {
    --   "danymat/neogen",
    --   config = function()
    --     require("neogen").setup {
    --       input_after_comment = true, -- (default: true) automatic jump (with insert mode) on inserted annotation
    --       languages = {
    --           python = {
    --               template = {
    --                   annotation_convention = "google_docstrings"
    --                   }
    --           },
    --       }
    --     }
    --   end,
    --   cmd = { "Neogen" },
    -- }

    use {
      'ntpeters/vim-better-whitespace',
      config = function()
        -- <leader>y - Automatically remove trailing whitespace
        vim.api.nvim_set_keymap(
          'n',
          '<leader>y',
          '<cmd>:StripWhitespace<cr>',
          { noremap = true, silent = true }
        )
        vim.cmd([[
          let g:better_whitespace_filetypes_blacklist=['startify', 'packer', 'toggleterm', 'diff', 'git', 'gitcommit', 'unite', 'qf', 'help', 'markdown', 'fugitive', 'ranger', '']
          let g:better_whitespace_operator=''
        ]])
      end

    }

    ---- ============================================================================ "
    ---- ===                           File Brwosing.                             === "
    ---- ============================================================================ "

    -- nvim-tree
    use {
      "kyazdani42/nvim-tree.lua",
      opt = true,
      wants = "nvim-web-devicons",
      cmd = { "NvimTreeToggle", "NvimTreeClose" },
      -- module = "nvim-tree",
      config = function()
        require("config.nvimtree").setup()
      end,
    }

    use {
      'francoiscabrol/ranger.vim',
      requires = {
        'rbgrouleff/bclose.vim'
      },
      config = function()
        -- Disable default mapping <leader>f
        vim.g.ranger_map_keys = 0
        -- let g:ranger_replace_netrw = 1 // open ranger when vim open a directory
      end
    }


    ---- ============================================================================ "
    ---- ===                                 Unicode.                             === "
    ---- ============================================================================ "

    -- Improved AnsiEsc.vim
    use {
      'powerman/vim-plugin-AnsiEsc'
    }
    -- use {
    --   'chrisbra/unicode.vim',
    --   config = function()
    --     vim.g.Unicode_ShowPreviewWindow = 1
    --     vim.api.nvim_set_keymap(
    --         'n',
    --         'ga',
    --         '<Plug>(UnicodeGA)',
    --         {noremap = true, silent = true}
    --     )
    --     vim.api.nvim_set_keymap(
    --         'n',
    --         '<leader>fu',
    --         '<Plug>(UnicodeFuzzy)',
    --         {noremap = true, silent = true}
    --     )
    --   end
    -- }


    -- ============================================================================ "
    -- ===                                 Markdown.                              === "
    -- ============================================================================ "
    --
    -- Markdown
    use {
      "iamcco/markdown-preview.nvim",
      run = function()
        vim.fn["mkdp#util#install"]()
      end,
      ft = "md",
      cmd = { "MarkdownPreview" },
    }

    use {
      'vim-pandoc/vim-pandoc',
      requires = {
        'vim-pandoc/vim-pandoc-syntax'
      },
      config = function()

        -- Command for creating reveal.js slides
        -- If you want your lists to display incrementally (one item at a time), use the -i option."
        -- With all HTML slide formats, the --self-contained option can be used to produce a single file that contains all of the data necessary to display the slide show, including linked scripts, stylesheets, images, and videos.

        vim.cmd [[
          let g:pandoc#filetypes#handled = ["pandoc", "markdown"]
          let g:pandoc#filetypes#pandoc_markdown = 0
          :command! CreateSlides Pandoc revealjs -s --mathjax -V theme=white -V revealjs-url=https://unpkg.com/reveal.js@3.9.2/
          :command! CreateSlidesProd Pandoc revealjs -s --mathjax --self-contained -V theme=white -V revealjs-url=https://unpkg.com/reveal.js@3.9.2/
          ":command CreateSlides Pandoc slidy -s --mathjax
        ]]
      end
    }


    -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    -- ━━━━━━━━━━━━━━━━━❰ Startup Screen ❱━━━━━━━━━━━━━━━━━━━━━━━━ --
    --
    use {
      'goolord/alpha-nvim',
      requires = { 'kyazdani42/nvim-web-devicons' },
      config = function()
        -- require 'alpha'.setup(require 'alpha.themes.startify'.config)
        require('config.alpha')
      end
    }


    -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    -- ━━━━━━━━━━━━━━━━━━━━━━━❰ UI ❱━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    --

    -- Nice select and input interfaces
    use {
      "stevearc/dressing.nvim",
      event = "BufReadPre",
      config = function()
        require("dressing").setup {
          input = { relative = "editor" },
          select = {
            backend = { "telescope", "fzf", "builtin" },
          },
        }
      end,
      disable = false,
    }

    -- zen-mode
    use {
      "folke/zen-mode.nvim",
      config = function()
        require("zen-mode").setup {
          -- your configuration comes here
          -- or leave it empty to use the default settings
          -- refer to the configuration section below
        }
      end
    }

    --sidebar for code outline
    use {
      "stevearc/aerial.nvim",
      config = function()
        require("aerial").setup()
      end,
      module = { "aerial" },
      cmd = { "AerialToggle" },
    }
    -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    -- ━━━━━━━━━━━━━━━━━❰ color/colorschemes ❱━━━━━━━━━━━━━━━━━━━━━━━━ --
    --
    use { -- The fastest Neovim colorizer.
      "xiyaowong/nvim-transparent",
      config = function()
        require("transparent").setup({
          enable = false, -- boolean: enable transparent
          extra_groups = { -- table/string: additional groups that should be cleared
            -- In particular, when you set it to 'all', that means all available groups

            -- example of akinsho/nvim-bufferline.lua
            "BufferLineTabClose",
            "BufferlineBufferSelected",
            "BufferLineFill",
            "BufferLineBackground",
            "BufferLineSeparator",
            "BufferLineIndicatorSelected",
          },
          exclude = {}, -- table: groups you don't want to clear
        })
      end,
    }

    use { -- The fastest Neovim colorizer.
      "norcalli/nvim-colorizer.lua",
      config = function()
        require("colorizer").setup({ "*" }, {
          RGB = true, -- #RGB hex codes
          RRGGBB = true, -- #RRGGBB hex codes
          RRGGBBAA = true, -- #RRGGBBAA hex codes
          rgb_fn = true, -- CSS rgb() and rgba() functions
          hsl_fn = true, -- CSS hsl() and hsla() functions
          css = true, -- Enable all CSS features: rgb_fn, hsl_fn, names, RGB, RRGGBB
          css_fn = true, -- Enable all CSS *functions*: rgb_fn, hsl_fn
        })
      end,
    }

    use { --  Show CSS Colors
      'ap/vim-css-color'
    }

    use { --  colorscheme for (neo)vim written in lua specially made for roshnivim
      'shaeinst/roshnivim-cs'
    }

    use { --[[
            Customizable colorscheme with excellent italic and bold support,
            dark and light variants. Made to work and look good with Tree-sitter.
          --]]
    'rafamadriz/neon',
    config = function()
      -- vim.cmd 'colorscheme neon'
    end
    }

    use {
      'mhartington/oceanic-next'
    }
    use {
      'NLKNguyen/papercolor-theme'
    }
    use {
      'haishanh/night-owl.vim'
    }
    use {
      'morhetz/gruvbox'
    }
    use {
      'safv12/andromeda.vim'
    }
    use {
      'phanviet/vim-monokai-pro'
    }
    use {
      'LunarVim/onedarker.nvim',
      -- config = function()
      --   vim.cmd 'colorscheme onedarker'
      -- end
    }
    use {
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


    use {
      "sainnhe/everforest",
      --[[ config = function() ]]
      --[[   vim.cmd 'colorscheme everforest' ]]
      --[[ end ]]
    }

    use {
      "sainnhe/gruvbox-material",
    }

    use {
      "folke/tokyonight.nvim",
    }

    use {
      "catppuccin/nvim",
    }

    use {
      "sainnhe/edge",
    }

    use {
      "sainnhe/sonokai",
    }

    use {
      "bluz71/vim-nightfly-guicolors",
    }

    use {
      "fenetikm/falcon",
    }

    use {
      "shaunsingh/nord.nvim",
      config = function()
        vim.cmd 'colorscheme nord'
      end
    }

    --[[ use { ]]
    --[[   "arcticicestudio/nord-vim" ]]
    --[[ } ]]

    use {
      "marko-cerovac/material.nvim",
    }

    use {
      "rebelot/kanagawa.nvim",
    }

    use {
      "EdenEast/nightfox.nvim",
    }

    use {
      "projekt0n/github-nvim-theme",
    }

    -- Bootstrap Neovim
    if packer_bootstrap then
      print "Restart Neovim required after installation!"
      require("packer").sync()
    end
  end

  -- Automatically set up your configuration after cloning packer.nvim
  -- Put this at the end after all plugins
  -- Init and start packer
  packer_init()
  local packer = require "packer"
  packer.init(conf)
  packer.startup(plugins)
end

return M
