-- ============================================================================ "
-- ===                            Load Packer                               === "
-- ============================================================================ "

local M = {}

function M.setup()
  -- Indicate first time installation
  local packer_bootstrap = false

  -- packer.nvim configuration
  local conf = {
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


    use { -- repeat plugin maps with "."
      'tpope/vim-repeat'
    }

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
      config = function()
        require('toggleterm').setup{
          -- size can be a number or function which is passed the current terminal
          -- size = 20 | function(term)
          --   if term.direction == "horizontal" then
          --     return 15
          --   elseif term.direction == "vertical" then
          --     return vim.o.columns * 0.4
          --   end
          -- end,
          open_mapping = [[<c-t>]],
          -- hide_numbers = true, -- hide the number column in toggleterm buffers
          -- shade_filetypes = {},
          shade_terminals = true,
          -- shading_factor = '<number>', -- the degree by which to darken to terminal colour, default: 1 for dark backgrounds, 3 for light
          -- start_in_insert = true,
          -- insert_mappings = true, -- whether or not the open mapping applies in insert mode
          -- persist_size = true,
          -- direction = 'vertical' | 'horizontal' | 'window' | 'float',
          direction = 'float',
          -- close_on_exit = true, -- close the terminal window when the process exits
          -- shell = vim.o.shell, -- change the default shell
          -- This field is only relevant if direction is set to 'float'
          float_opts = {
            -- The border key is *almost* the same as 'nvim_open_win'
            -- see :h nvim_open_win for details on borders however
            -- the 'curved' border is a custom border type
            -- not natively supported but implemented in this plugin.
            -- border = 'single' | 'double' | 'shadow' | 'curved' | ... other options supported by win open
            border = 'curved',
            -- width = <value>,
            -- height = <value>,
            winblend = 3,
            -- highlights = {
            --   border = "Normal",
            --   background = "Normal",
          }
        }
      end
    }

    use {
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
    }

  ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
  ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━❰ LSP & Tree Sitter❱━━━ --
    use {
        'nvim-treesitter/nvim-treesitter',
        -- requires = {
        --   'p00f/nvim-ts-rainbow'
        -- },
        run = ':TSUpdate',
        config = function()
          require'nvim-treesitter.configs'.setup {
            highlight = {
              enable = true,
              disable = {},
            },
            -- Section for nvim-ts-rainbow
            -- rainbow = {
            --   enable = true,
            --   -- disable = { "jsx", "cpp" }, list of languages you want to disable the plugin for
            --   extended_mode = true, -- Also highlight non-bracket delimiters like html tags, boolean or table: lang -> boolean
            --   max_file_lines = nil, -- Do not enable for files with more than n lines, int
            --   -- colors = {}, -- table of hex strings
            --   -- termcolors = {} -- table of colour name strings
            -- },
            indent = {
              enable = false,
              disable = {},
            },
            ensure_installed = {
              "tsx",
              "toml",
              "php",
              "json",
              "yaml",
              "html",
              "python",
              "dockerfile",
              "r",
              "bash",
              "regex",
              "vim",
              "bibtex",
              "latex",
              "lua"
            },
          }

          local parser_config = require "nvim-treesitter.parsers".get_parser_configs()
          parser_config.tsx.used_by = { "javascript", "typescript.tsx" }
        end
    }

    use {
      "hrsh7th/nvim-cmp",
      event = "InsertEnter",
      opt = true,
      config = function()
        require("config.cmp").setup()
      end,
      wants = { "LuaSnip" },
      requires = {
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-path",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-calc",
        "hrsh7th/cmp-nvim-lua",
        "ray-x/cmp-treesitter",
        "hrsh7th/cmp-cmdline",
        "saadparwaiz1/cmp_luasnip",
        "hrsh7th/cmp-nvim-lsp-signature-help",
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
      disable = not PLUGINS.nvim_cmp.enabled,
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
    if PLUGINS.nvim_cmp.enabled then
      use {
        "neovim/nvim-lspconfig",
        opt = true,
        -- event = "VimEnter",
        event = { "BufReadPre" },
        -- wants = { "nvim-lsp-installer", "lsp_signature.nvim", "cmp-nvim-lsp" },
        wants = {
          "nvim-lsp-installer",
          "cmp-nvim-lsp",
          "lua-dev.nvim",
          "vim-illuminate",
          "null-ls.nvim",
          "schemastore.nvim",
          "nvim-lsp-ts-utils",
        },
        config = function()
          require("config.lsp").setup()
        end,
        requires = {
          "williamboman/nvim-lsp-installer",
          "folke/lua-dev.nvim",
          "RRethy/vim-illuminate",
          "jose-elias-alvarez/null-ls.nvim",
          -- {
          --   "j-hui/fidget.nvim",
          --   config = function()
          --     require("fidget").setup {}
          --   end,
          -- },
          "b0o/schemastore.nvim",
          "jose-elias-alvarez/nvim-lsp-ts-utils",
          -- "ray-x/lsp_signature.nvim",
        },
      }
    end

    --use {
    --  'ray-x/navigator.lua',
    --  requires = {'ray-x/guihua.lua',
				--'nvim-treesitter/nvim-treesitter',
				--'nvim-treesitter/nvim-treesitter-refactor',
				--run = 'cd lua/fzy && make'},
    --  config = function()
    --    require'navigator'.setup({
    --      width = 0.75, -- max width ratio (number of cols for the floating window) / (window width)
    --      height = 0.3, -- max list window height, 0.3 by default
    --      preview_height = 0.35, -- max height of preview windows
    --      border = {"╭", "─", "╮", "│", "╯", "─", "╰", "│"}, -- border style, can be one of 'none', 'single', 'double',
    --                                                         -- 'shadow', or a list of chars which defines the border
    --      icons = {
    --        diagnostic_info = [[⚡]],
    --        diagnostic_hint = [[⚠]],
    --      },
					--default_mapping = true,  -- set to false if you will remap every key
    --      keymaps = {
						---- {key = "gK", func = "declaration()"}, -- a list of key maps
						--{key = "gs", func = "require('navigator.treesitter').buf_ts()"}
					--}, -- a list of key maps
    --    })
    --  end
    --}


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
  ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━❰ git ❱━━━━━━━━━━━━━━━━ --

    use { -- Git signs written in pure lua
        'lewis6991/gitsigns.nvim',
        requires = {
          'nvim-lua/plenary.nvim'
        },
        -- tag = 'release', -- To use the latest release
        config = function()
          require('gitsigns').setup {
            signs = {
              add          = {hl = 'GitSignsAdd'   , text = '│', numhl='GitSignsAddNr'   , linehl='GitSignsAddLn'},
              change       = {hl = 'GitSignsChange', text = '│', numhl='GitSignsChangeNr', linehl='GitSignsChangeLn'},
              delete       = {hl = 'GitSignsDelete', text = '_', numhl='GitSignsDeleteNr', linehl='GitSignsDeleteLn'},
              topdelete    = {hl = 'GitSignsDelete', text = '‾', numhl='GitSignsDeleteNr', linehl='GitSignsDeleteLn'},
              changedelete = {hl = 'GitSignsChange', text = '~', numhl='GitSignsChangeNr', linehl='GitSignsChangeLn'},
            },
            signcolumn = true,  -- Toggle with `:Gitsigns toggle_signs`
            numhl      = false, -- Toggle with `:Gitsigns toggle_numhl`
            linehl     = false, -- Toggle with `:Gitsigns toggle_linehl`
            word_diff  = false, -- Toggle with `:Gitsigns toggle_word_diff`
            keymaps = {
              -- Default keymap options
              noremap = true,
            },
            watch_index = {
              interval = 1000,
              follow_files = true
            },
            attach_to_untracked = true,
            current_line_blame = true, -- Toggle with `:Gitsigns toggle_current_line_blame`
            current_line_blame_opts = {
              virt_text = true,
              virt_text_pos = 'eol', -- 'eol' | 'overlay' | 'right_align'
              delay = 1000,
            },
            current_line_blame_formatter_opts = {
              relative_time = false
            },
            sign_priority = 6,
            update_debounce = 100,
            status_formatter = nil, -- Use default
            max_file_length = 40000,
            preview_config = {
              -- Options passed to nvim_open_win
              border = 'single',
              style = 'minimal',
              relative = 'cursor',
              row = 0,
              col = 1
            },
            use_internal_diff = true,  -- If vim.diff or luajit is present
            yadm = {
              enable = false
            },
          }
        end
    }

    use {
      'pwntester/octo.nvim',
      config = function()
        require('octo').setup{}
      end
    }

    use { 'tpope/vim-fugitive' }

    use {
      -- Better git diff view
      'sindrets/diffview.nvim',
      requires = {'nvim-lua/plenary.nvim',
		              'kyazdani42/nvim-web-devicons'
                },
    }

    -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    -- ━━━━━━━━━━━━━━━━━❰ telescope ❱━━━━━━━━━━━━━━━━━━━ --

    use { -- Find, Filter, Preview, Pick. All lua, all the time.
        'nvim-telescope/telescope.nvim',
          requires = {
            {'nvim-lua/popup.nvim'},
            {'nvim-lua/plenary.nvim'},
            -- {'nvim-telescope/telescope-project.nvim'},
            {'nvim-telescope/telescope-fzf-native.nvim', run = 'make'} -- FZF sorter for telescope written in c
          },
          config = function()
            require('telescope').setup{
              defaults = {
                vimgrep_arguments = {
                  'rg',
                  '--color=never',
                  '--no-heading',
                  '--with-filename',
                  '--line-number',
                  '--column',
                  '--smart-case'
                },
                prompt_prefix = "> ",
                selection_caret = "> ",
                entry_prefix = "  ",
                initial_mode = "insert",
                selection_strategy = "reset",
                sorting_strategy = "descending",
                layout_strategy = "horizontal",
                layout_config = {
                  horizontal = {
                    mirror = false,
                  },
                  vertical = {
                    mirror = false,
                  },
                },
                file_sorter =  require'telescope.sorters'.get_fuzzy_file,
                file_ignore_patterns = {},
                generic_sorter =  require'telescope.sorters'.get_generic_fuzzy_sorter,
                winblend = 0,
                border = {},
                borderchars = { '─', '│', '─', '│', '╭', '╮', '╯', '╰' },
                color_devicons = true,
                use_less = true,
                path_display = {},
                set_env = { ['COLORTERM'] = 'truecolor' }, -- default = nil,
                file_previewer = require'telescope.previewers'.vim_buffer_cat.new,
                grep_previewer = require'telescope.previewers'.vim_buffer_vimgrep.new,
                qflist_previewer = require'telescope.previewers'.vim_buffer_qflist.new,
                -- Developer configurations: Not meant for general override
                buffer_previewer_maker = require'telescope.previewers'.buffer_previewer_maker
              },
              extensions = {
              }
            }
            vim.api.nvim_set_keymap(
                'n',
                '<leader>fp',
                ":lua require'telescope'.extensions.project.project{}<CR>",
                {noremap = true, silent = true}
            )
            vim.api.nvim_set_keymap(
                'n',
                '<leader>ff',
                '<cmd>Telescope find_files<cr>',
                {noremap = true, silent = true}
            )
            vim.api.nvim_set_keymap(
                'n',
                '<leader>fg',
                '<cmd>Telescope live_grep<cr>',
                {noremap = true, silent = true}
            )
            vim.api.nvim_set_keymap(
                'n',
                '<leader>fb',
                '<cmd>Telescope buffers<cr>',
                {noremap = true, silent = true}
            )
            vim.api.nvim_set_keymap(
                'n',
                '<leader>fh',
                '<cmd>Telescope help_tags<cr>',
                {noremap = true, silent = true}
            )
            vim.api.nvim_set_keymap(
                'n',
                '<leader>fs',
                '<cmd>Telescope lsp_document_symbols<cr>',
                {noremap = true, silent = true}
            )
            vim.api.nvim_set_keymap(
                'n',
                '<leader>fw',
                '<cmd>Telescope lsp_dynamic_workspace_symbols<cr>',
                {noremap = true, silent = true}
            )
          end
        }

    ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    ---- ━━━━━━━━━━━━━━━━━❰ Editing ❱━━━━━━━━━━━━━━━━━━━━━ --

    use {
      -- Use gcc to comment out a line (takes a count),
      -- gc to comment out the target of a motion (for example,
      -- gcap to comment out a paragraph), gc in visual mode to comment out the selection,
      -- and gc in operator pending mode to target a comment.
      'tpope/vim-commentary'
    }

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
      ]]--
      'tpope/vim-surround'
    }

    use {
      -- Vim plugin that provides additional text objects
      -- To change the text in the next pair of parentheses, use the cin) command
      'wellle/targets.vim'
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
         vim.g.qs_highlight_on_keys = {'f', 'F', 't', 'T'}
       end
     }

    ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    ---- ━━━━━━━━━━━━━━━━━❰ Misc ❱━━━━━━━━━━━━━━━━━━━━━━━━ --

    use { -- lua `fork` of vim-web-devicons for neovim
          'kyazdani42/nvim-web-devicons',
          config = function() require('nvim-web-devicons') end
        }


  ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
  ---- ━━━━━━━━━━━━━━━━━❰ status/bufferline ❱━━━━━━━━━━━━━━━━━━━ --


  -- Status line
   use {
     "nvim-lualine/lualine.nvim",
     after = "nvim-treesitter",
     config = function()
       require("config.lualine").setup()
     end,
     wants = "nvim-web-devicons",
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


  -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
  -- ━━━━━━━━━━━━━━━━━❰ utilities ❱━━━━━━━━━━━━━━━━━━━━━━━━━━━ --

  use { -- Vimwiki
    'vimwiki/vimwiki',
    config = function()
     -- Only files in vimwiki folder are seen as vimwiki
      -- vim.g.vimwiki_ext2syntax = {}


      -- Ignore markdown files
      vim.g.vimwiki_global_ext = 0
      vim.g.vimwiki_auto_header = 1
      vim.g.vimwiki_markdown_link_ext = 1
      vim.g.vimwiki_list = {{path= '~/vimwiki',
                             syntax= 'markdown',
                             ext= '.md',
                             nested_syntaxes= {
                               python= 'python',
                               js='javascript',
                               html='html',
                               bash='bash',
                               yaml='yaml',
                               dockerfile='dockerfile'
                             },
                             links_space_char= '_'}}
      vim.cmd[[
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

  use {
    'kkoomen/vim-doge',
    run = ':call doge#install()',
    config = function()
      vim.g.doge_doc_standard_python = 'google'
    end
  }

  use {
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

  use {
    --Improved AnsiEsc.vim
  'powerman/vim-plugin-AnsiEsc'
  }

  ---- ============================================================================ "
  ---- ===                                 Unicode.                             === "
  ---- ============================================================================ "
    use {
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
    }


  -- ============================================================================ "
  -- ===                                 Pandoc.                              === "
  -- ============================================================================ "
    -- use {
    --   'vim-pandoc/vim-pandoc',
    --   requires = {
    --     'vim-pandoc/vim-pandoc-syntax'
    --   },
    --   config = function()

    --     -- Command for creating reveal.js slides
    --     -- If you want your lists to display incrementally (one item at a time), use the -i option."
    --     -- With all HTML slide formats, the --self-contained option can be used to produce a single file that contains all of the data necessary to display the slide show, including linked scripts, stylesheets, images, and videos.

    --     vim.cmd[[
    --       let g:pandoc#filetypes#handled = ["pandoc", "markdown"]
    --       let g:pandoc#filetypes#pandoc_markdown = 0
    --       :command! CreateSlides Pandoc revealjs -s --mathjax -V theme=white -V revealjs-url=https://unpkg.com/reveal.js@3.9.2/
    --       :command! CreateSlidesProd Pandoc revealjs -s --mathjax --self-contained -V theme=white -V revealjs-url=https://unpkg.com/reveal.js@3.9.2/
    --       ":command CreateSlides Pandoc slidy -s --mathjax
    --     ]]
    --   end
    -- }

  -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
  -- ━━━━━━━━━━━━━━━━━❰ color/colorschemes ❱━━━━━━━━━━━━━━━━━━━━━━━━ --
  --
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
      config = function()
        vim.cmd 'colorscheme onedarker'
      end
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
