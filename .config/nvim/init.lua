local cmd = vim.cmd  -- to execute Vim commands e.g. cmd('pwd')
local fn = vim.fn    -- to call Vim functions e.g. fn.bufnr()
local g = vim.g      -- a table to access global variables
local opt = vim.opt  -- to opt.options
local api = vim.api  -- to execute vim api

-- ============================================================================ "
-- ===                            General Config                            === "
-- ============================================================================ "

opt.encoding = 'UTF-8'
opt.fileformat = 'unix'

-- Highlight current cursor line
opt.cursorline = true

-- Yank and paste with the system clipboard
opt.clipboard = 'unnamedplus'

-- -- WSL yank support
-- api.nvim_command([[
--   let s:clip = '/mnt/c/Windows/System32/clip.exe'
--   if executable(s:clip)
--       augroup WSLYank
--           autocmd!
--           autocmd TextYankPost * if v:event.operator ==# 'y' | call system(s:clip, @0) | endif
--       augroup END
--   endif
-- ]])

-- Hides buffers instead of closing them
opt.hidden = true

-- Mouse Support
opt.mouse = 'a'

-- === TAB/Space settings ===
-- Insert spaces when TAB is pressed.
opt.expandtab = true

-- Change number of spaces that a <Tab> counts for during editing ops
opt.softtabstop = 2

-- Indentation amount for < and > commands.
opt.shiftwidth = 2

-- See 8 lines at anytime above and below curser
opt.scrolloff = 8

-- Set number of characters per line to 80
opt.textwidth = 80

-- do not wrap long lines by default
opt.wrap = false

-- Don't highlight current cursor line
--opt.nocursorline

-- Autoopt.to current directory
--opt.autochdir

-- Better display for messages
opt.cmdheight = 1

-- Incremental (“live”) :substitute function
opt.inccommand = 'split'

-- === Search === "
-- ignore case when searching
opt.ignorecase = true

-- if the search string has an upper case letter in it, the search will be case sensitive
opt.smartcase = true

-- Automatically re-read file if a change was detected outside of vim
opt.autoread = true

-- No swap file
opt.swapfile = false

opt.number = true                   -- Show line numbers
opt.relativenumber = true						-- Show relative numbers

api.nvim_command('augroup numbertoggle')
api.nvim_command('autocmd!')
api.nvim_command('autocmd BufEnter,FocusGained,InsertLeave * set relativenumber')
api.nvim_command('autocmd BufLeave,FocusLost,InsertEnter   * set norelativenumber')
api.nvim_command('augroup END')
-- api.nvim_command([[
-- augroup numbertoggle
--   autocmd!
--   autocmd BufEnter,FocusGained,InsertLeave * set relativenumber
--   autocmd BufLeave,FocusLost,InsertEnter   * set norelativenumber
-- augroup END
-- ]])



-- ============================================================================ "
-- ===                                UI                                    === "
-- ============================================================================ "

-- Enable true color support
opt.termguicolors = true            -- True color support

-- Set floating window to be slightly transparent
opt.winbl = 10


-- ============================================================================ "
-- ===                             KEY MAPPINGS                             === "
-- ============================================================================ "

local function map(mode, lhs, rhs, opts)
  local options = {noremap = true}
  if opts then options = vim.tbl_extend('force', options, opts) end
  vim.api.nvim_set_keymap(mode, lhs, rhs, options)
end

-- === Set local leader ===
g.maplocalleader = ","

-- === Search shorcuts === "
--   <leader>h - Find and replace
--   <leader>/ - Claer highlighted search terms while preserving history
map('', '<leader>h', ':%s###<left><left>')
map('', '<leader>/', ':nohlsearch<CR>')

-- === Inser one single character in normal mode ===
-- map('', '<C-i>', ':exec "normal i".nr2char(getchar())."\e"<CR>')
-- map('', '<C-s>', ':exec "normal a".nr2char(getchar())."\e"<CR>')


-- ============================================================================ "
-- ===                                 Quickfix List                              === "
-- ============================================================================ "

-- When using `dd` in the quickfix list, remove the item from the quickfix list.
api.nvim_command([[
function! RemoveQFItem()
  let curqfidx = line('.') - 1
  let qfall = getqflist()
  call remove(qfall, curqfidx)
  call setqflist(qfall, 'r')
  execute curqfidx + 1 . "cfirst"
  :copen
endfunction
:command! RemoveQFItem :call RemoveQFItem()
]])

-- Use map <buffer> to only map dd in the quickfix window. Requires +localmap
api.nvim_command([[
autocmd FileType qf map <buffer> dd :RemoveQFItem<cr>
]])

-- Clear Quickfix list
map('', '<leader>q', '<cmd>call setqflist([])<cr>')

-- ============================================================================ "
-- ===                                 MISC.                                === "
-- ============================================================================ "

-- Command for formating json
api.nvim_command(':command JSONFORMAT %!python -m json.tool')

-- Create nice PDF from Markdown using eisvogel template
-- https://github.com/Wandmalfarbe/pandoc-latex-template
api.nvim_command(':command Md2pdf !pandoc % -o %:r.pdf --from markdown --template eisvogel --listings')

-- api.nvim_commant(':command languageserver_capabilities :lua print(vim.inspect(vim.lsp.buf_get_clients()[1].resolved_capabilities))')


-- ============================================================================ "
-- ===                            Load Packer                               === "
-- ============================================================================ "

local install_path = fn.stdpath('data')..'/site/pack/packer/start/packer.nvim'
if fn.empty(fn.glob(install_path)) > 0 then
  packer_bootstrap = fn.system({'git', 'clone', '--depth', '1', 'https://github.com/wbthomason/packer.nvim', install_path})
end

-- ============================================================================ "
-- ===                              Plugins                                 === "
-- ============================================================================ "

return require('packer').startup({function(use)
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

  -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
  -- ━━━━━━━━━━━━━━━━━━━━━━━━━━❰ LSP & Tree Sitter❱━━━ --
    use {
        'nvim-treesitter/nvim-treesitter',
        requires = {
          'p00f/nvim-ts-rainbow'
        },
        run = ':TSUpdate',
        config = function()
          require'nvim-treesitter.configs'.setup {
            highlight = {
              enable = true,
              disable = {},
            },
            -- Section for nvim-ts-rainbow
            rainbow = {
              enable = true,
              -- disable = { "jsx", "cpp" }, list of languages you want to disable the plugin for
              extended_mode = true, -- Also highlight non-bracket delimiters like html tags, boolean or table: lang -> boolean
              max_file_lines = nil, -- Do not enable for files with more than n lines, int
              -- colors = {}, -- table of hex strings
              -- termcolors = {} -- table of colour name strings
            },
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
        'neovim/nvim-lspconfig',
        requires = {
          'hrsh7th/cmp-nvim-lsp',
          'hrsh7th/nvim-cmp',
          'hrsh7th/cmp-buffer',
          'hrsh7th/cmp-path',
          'hrsh7th/cmp-cmdline',

          -- For vsnip users.
          -- Plug 'hrsh7th/cmp-vsnip',
          -- Plug 'hrsh7th/vim-vsnip',

          -- For luasnip users.
          'L3MON4D3/LuaSnip',
          'saadparwaiz1/cmp_luasnip',

          -- For ultisnips users.
          -- 'SirVer/ultisnips'
          -- 'quangnguyen30192/cmp-nvim-ultisnips'

          -- For snippy users.
          -- 'dcampos/nvim-snippy'
          -- 'dcampos/cmp-snippy'
          --
          -- Icons
          'onsails/lspkind-nvim',
          -- Autopairs
          'windwp/nvim-autopairs',
          -- JSON Schemas
          'b0o/schemastore.nvim',
          -- typescript
          'jose-elias-alvarez/nvim-lsp-ts-utils',

          -- General Purpose langserver (alternative to efm)
          'jose-elias-alvarez/null-ls.nvim',
          -- LSP Progress
          -- {
          --   "j-hui/fidget.nvim",
          --   config = function()
          --     require("fidget").setup {}
          --   end,
          -- },
        },
        config = function()

          vim.opt.completeopt = {menu, menuone, noselect}

          -- Use an on_attach function to only map the following keys
          -- after the language server attaches to the current buffer

          local nvim_lsp = require'lspconfig'

          -- local function buf_set_keymap(...) vim.api.nvim_buf_set_keymap(bufnr, ...) end
          -- local on_attach = function(client, bufnr)
          -- --   -- Mappings.
          -- --   local opts = { noremap = true, silent = true }
          -- --   -- buf_set_keymap('n', 'gD', '<Cmd>lua vim.lsp.buf.definition()<CR>', opts)
          -- --   -- buf_set_keymap('n', '<leader>rn', '<cmd>lua vim.lsp.buf.rename()<CR>', opts)
          -- --   -- buf_set_keymap('n', 'K', '<cmd>lua vim.lsp.buf.hover()<CR>', opts)
          -- end

          -- luasnip setup
          local luasnip = require 'luasnip'

          -- Setup nvim-cmp.
          require('nvim-autopairs').setup{
            disable_filetype = { "TelescopePrompt" , "guihua", "guihua_rust", "clap_input" }
          }

          -- If you want insert `(` after select function or method item
          local cmp_autopairs = require('nvim-autopairs.completion.cmp')
          local cmp = require'cmp'
          local lspkind = require('lspkind')

					-- if vim.o.ft == 'clap_input' and vim.o.ft == 'guihua' and vim.o.ft == 'guihua_rust' then
					-- 	cmp.setup.buffer { completion = {enable = false} }
					-- end

          cmp.event:on( 'confirm_done', cmp_autopairs.on_confirm_done({  map_char = { tex = '' } }))
          -- add a lisp filetype (wrap my-function), FYI: Hardcoded = { "clojure", "clojurescript", "fennel", "janet" }
          cmp_autopairs.lisp[#cmp_autopairs.lisp+1] = "racket"

          cmp.setup({
            snippet = {
              -- REQUIRED - you must specify a snippet engine
              expand = function(args)
                -- vim.fn["vsnip#anonymous"](args.body) -- For `vsnip` users.
                require('luasnip').lsp_expand(args.body) -- For `luasnip` users.
                -- vim.fn["UltiSnips#Anon"](args.body) -- For `ultisnips` users.
                -- require'snippy'.expand_snippet(args.body) -- For `snippy` users.
              end,
            },
            -- formatting = {
            --   format = lspkind.cmp_format(),
            -- },
            mapping = {
                ['<C-p>'] = cmp.mapping.select_prev_item(),
                ['<C-n>'] = cmp.mapping.select_next_item(),
                ['<C-d>'] = cmp.mapping.scroll_docs(-4),
                ['<C-f>'] = cmp.mapping.scroll_docs(4),
                ['<C-Space>'] = cmp.mapping.complete(),
                ['<C-e>'] = cmp.mapping.close(),
                ['<CR>'] = cmp.mapping.confirm {
                  behavior = cmp.ConfirmBehavior.Replace,
                  select = true,
                },
                ['<Tab>'] = function(fallback)
                  if cmp.visible() then
                    cmp.select_next_item()
                  elseif luasnip.expand_or_jumpable() then
                    vim.fn.feedkeys(vim.api.nvim_replace_termcodes('<Plug>luasnip-expand-or-jump', true, true, true), '')
                  else
                    fallback()
                  end
                end,
                ['<S-Tab>'] = function(fallback)
                  if cmp.visible() then
                    cmp.select_prev_item()
                  elseif luasnip.jumpable(-1) then
                    vim.fn.feedkeys(vim.api.nvim_replace_termcodes('<Plug>luasnip-jump-prev', true, true, true), '')
                  else
                    fallback()
                  end
                end,
              },
            sources = cmp.config.sources({
              { name = 'nvim_lsp' },
              -- { name = 'vsnip' }, -- For vsnip users.
              { name = 'luasnip' }, -- For luasnip users.
              -- { name = 'ultisnips' }, -- For ultisnips users.
              -- { name = 'snippy' }, -- For snippy users.
            }, {
              { name = 'buffer' },
            })
          })

          -- Use buffer source for `/` (if you enabled `native_menu`, this won't work anymore).
          cmp.setup.cmdline('/', {
            sources = {
              { name = 'buffer' }
            }
          })

          -- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
          -- cmp.setup.cmdline(':', {
          --   sources = cmp.config.sources({
          --     { name = 'path' }
          --   }, {
          --     { name = 'cmdline' }
          --   })
          -- })

          -- Setup lspconfig.
          local capabilities = require('cmp_nvim_lsp').update_capabilities(vim.lsp.protocol.make_client_capabilities())

          local function on_attach(client, bufnr)
            -- Enable completion triggered by <C-X><C-O>
            -- See `:help omnifunc` and `:help ins-completion` for more information.
            vim.api.nvim_buf_set_option(bufnr, "omnifunc", "v:lua.vim.lsp.omnifunc")

            -- Use LSP as the handler for formatexpr.
            -- See `:help formatexpr` for more information.
            vim.api.nvim_buf_set_option(0, "formatexpr", "v:lua.vim.lsp.formatexpr()")

            -- Configure key mappings
            -- require("config.lsp.keymaps").setup(client, bufnr)

            -- Configure highlighting
            require("config.lsp.highlighter").setup(client)

            -- Configure formatting
            require("config.lsp.null-ls.formatters").setup(client, bufnr)
          end

          local opts = {
            on_attach = on_attach,
            capabilities = capabilities,
            flags = {
              debounce_text_changes = 150,
            },
          }

          -- null-ls
          require("config.lsp.null-ls").setup(opts)


          -- LSP Config Autocomplete Setup
          nvim_lsp.tsserver.setup({
            on_attach = function(client)
                -- Resolve null-ls eslint formating conflict
                client.resolved_capabilities.document_formatting = false
                client.resolved_capabilities.document_range_formatting = false

                local ts_utils = require("nvim-lsp-ts-utils")

                -- defaults
                ts_utils.setup({
                    debug = false,
                    disable_commands = false,
                    enable_import_on_completion = false,

                    -- import all
                    import_all_timeout = 5000, -- ms
                    -- lower numbers = higher priority
                    import_all_priorities = {
                        same_file = 1, -- add to existing import statement
                        local_files = 2, -- git files or files with relative path markers
                        buffer_content = 3, -- loaded buffer content
                        buffers = 4, -- loaded buffer names
                    },
                    import_all_scan_buffers = 100,
                    import_all_select_source = false,
                    -- if false will avoid organizing imports
                    always_organize_imports = true,

                    -- filter diagnostics
                    filter_out_diagnostics_by_severity = {},
                    filter_out_diagnostics_by_code = {},

                    -- inlay hints
                    auto_inlay_hints = true,
                    inlay_hints_highlight = "Comment",
                    inlay_hints_priority = 200, -- priority of the hint extmarks
                    inlay_hints_throttle = 150, -- throttle the inlay hint request
                    inlay_hints_format = { -- format options for individual hint kind
                        Type = {},
                        Parameter = {},
                        Enum = {},
                        -- Example format customization for `Type` kind:
                        -- Type = {
                        --     highlight = "Comment",
                        --     text = function(text)
                        --         return "->" .. text:sub(2)
                        --     end,
                        -- },
                    },

                    -- update imports on file move
                    update_imports_on_move = false,
                    require_confirmation_on_move = false,
                    watch_dir = nil,
                })

                -- required to fix code action ranges and filter diagnostics
                ts_utils.setup_client(client)

                -- no default maps, so you may want to define some here
                local opts = { silent = true }
                vim.api.nvim_buf_set_keymap(bufnr, "n", "gs", ":TSLspOrganize<CR>", opts)
                vim.api.nvim_buf_set_keymap(bufnr, "n", "<space>rn", ":TSLspRenameFile<CR>", opts)
                vim.api.nvim_buf_set_keymap(bufnr, "n", "gi", ":TSLspImportAll<CR>", opts)
            end,
            capabilities = capabilities
          })

          -- local languageServerPath = vim.fn.stdpath("config").."/lua/languageserver"
          -- local cmd = {"ngserver", "--stdio", "--tsProbeLocations", languageServerPath , "--ngProbeLocations", languageServerPath}

          nvim_lsp.angularls.setup({
              -- on_attach = on_attach,
              capabilities = capabilities,
              -- cmd = cmd,
              -- on_new_config = function(new_config, new_root_dir)
              --     new_config.cmd = cmd
              -- end,
          })

          nvim_lsp.pyright.setup {
            on_attach = function(client)
                -- Resolve null-ls eslint formating conflict
                client.resolved_capabilities.document_formatting = false
                client.resolved_capabilities.document_range_formatting = false
              end,
            capabilities = capabilities
            -- before_init = function(client)
            --     client.config.settings.python.pythonPath = get_python_path(client.config.root_dir)
            -- end
          }

          nvim_lsp.dockerls.setup {
            -- on_attach = on_attach,
            capabilities = capabilities
          }

          nvim_lsp.r_language_server.setup {
            -- on_attach = on_attach,
            capabilities = capabilities
          }

          nvim_lsp.yamlls.setup{
            -- on_attach = on_attach,
            capabilities = capabilities,
            settings = {
              yaml = {
								schemaStore = {
									url = "https://www.schemastore.org/api/json/catalog.json",
									enable = true,
								},
                schemas = {
                  ["https://raw.githubusercontent.com/instrumenta/kubernetes-json-schema/master/master-standalone-strict/all.json"] = '/*-k8s.yaml',
              }
              }
            }
          }

          -- nvim_lsp.efm.setup {
          --   on_attach = on_attach,
          --   capabilities = capabilities
          -- }
          --
          nvim_lsp.jsonls.setup{
            -- on_attach = on_attach,
            capabilities = capabilities,
            settings = {
              json = {
                schemas = require('schemastore').json.schemas()
            }
          }
				}
        end
    }

    use {
      'ray-x/navigator.lua',
      requires = {'ray-x/guihua.lua',
				'nvim-treesitter/nvim-treesitter',
				'nvim-treesitter/nvim-treesitter-refactor',
				run = 'cd lua/fzy && make'},
      config = function()
        require'navigator'.setup({
          width = 0.75, -- max width ratio (number of cols for the floating window) / (window width)
          height = 0.3, -- max list window height, 0.3 by default
          preview_height = 0.35, -- max height of preview windows
          border = {"╭", "─", "╮", "│", "╯", "─", "╰", "│"}, -- border style, can be one of 'none', 'single', 'double',
                                                             -- 'shadow', or a list of chars which defines the border
          icons = {
            diagnostic_info = [[⚡]],
            diagnostic_hint = [[⚠]],
          },
					default_mapping = true,  -- set to false if you will remap every key
          keymaps = {
						-- {key = "gK", func = "declaration()"}, -- a list of key maps
						{key = "gs", func = "require('navigator.treesitter').buf_ts()"}
					}, -- a list of key maps
        })
      end
    }


  -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
  -- ━━━━━━━━━━━━━━━━━❰ LaTEX ❱━━━━━━━━━━━━━━━━━━━━━━━━ --
    use {
      'lervag/vimtex',
      config = function()
        vim.g.vimtex_view_method = 'zathura'
        vim.g.vimtex_fold_enabled = 1
        vim.g.vimtex_complete_close_braces = 1
        vim.g.vimtex_compiler_progname = 'nvr'
        vim.g.tex_flavor = 'latex'
      end
    }

  -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
  -- ━━━━━━━━━━━━━━━━━❰ Python ❱━━━━━━━━━━━━━━━━━━━━━━ --
    use {
      'tmhedberg/SimpylFold',
      config = function()
        -- Preview docstring in fold text
        vim.g.SimpylFold_docstring_preview = 1
      end
    }

  -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
  -- ━━━━━━━━━━━━━━━━━❰ R ❱━━━━━━━━━━━━━━━━━━━━━━ --
    use {
      'jalvesaq/Nvim-R',
      branch = 'stable'
    }
  -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
  -- ━━━━━━━━━━━━━━━━━━━━━━━━━━❰ git ❱━━━━━━━━━━━━━━━━ --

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

              -- ['n ]c'] = { expr = true, "&diff ? ']c' : '<cmd>lua require\"gitsigns.actions\".next_hunk()<CR>'"},
              -- ['n [c'] = { expr = true, "&diff ? '[c' : '<cmd>lua require\"gitsigns.actions\".prev_hunk()<CR>'"},

              -- ['n <leader>hs'] = '<cmd>lua require"gitsigns".stage_hunk()<CR>',
              -- ['v <leader>hs'] = '<cmd>lua require"gitsigns".stage_hunk({vim.fn.line("."), vim.fn.line("v")})<CR>',
              -- ['n <leader>hu'] = '<cmd>lua require"gitsigns".undo_stage_hunk()<CR>',
              -- ['n <leader>hr'] = '<cmd>lua require"gitsigns".reset_hunk()<CR>',
              -- ['v <leader>hr'] = '<cmd>lua require"gitsigns".reset_hunk({vim.fn.line("."), vim.fn.line("v")})<CR>',
              -- ['n <leader>hR'] = '<cmd>lua require"gitsigns".reset_buffer()<CR>',
              -- ['n <leader>gp'] = '<cmd>lua require"gitsigns".preview_hunk()<CR>',
              -- ['n <leader>gb'] = '<cmd>lua require"gitsigns".blame_line(true)<CR>',
              -- ['n <leader>hS'] = '<cmd>lua require"gitsigns".stage_buffer()<CR>',
              -- ['n <leader>hU'] = '<cmd>lua require"gitsigns".reset_buffer_index()<CR>',

              -- -- Text objects
              -- ['o ih'] = ':<C-U>lua require"gitsigns.actions".select_hunk()<CR>',
              -- ['x ih'] = ':<C-U>lua require"gitsigns.actions".select_hunk()<CR>'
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

    -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    -- ━━━━━━━━━━━━━━━━━❰ Editing ❱━━━━━━━━━━━━━━━━━━━━━ --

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

    -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
    -- ━━━━━━━━━━━━━━━━━❰ Misc ❱━━━━━━━━━━━━━━━━━━━━━━━━ --

    use { -- lua `fork` of vim-web-devicons for neovim
          'kyazdani42/nvim-web-devicons',
          config = function() require('nvim-web-devicons') end
        }


  -- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
  -- ━━━━━━━━━━━━━━━━━❰ status/bufferline ❱━━━━━━━━━━━━━━━━━━━ --


  -- Status line
  use {
    "nvim-lualine/lualine.nvim",
    after = "nvim-treesitter",
    config = function()
      require("config.lualine").setup()
    end,
    wants = "nvim-web-devicons",
  }
	-- use {
	-- 	'hoob3rt/lualine.nvim',
	-- 	requires = {'kyazdani42/nvim-web-devicons', opt = true},
	-- 	config = function()
      -- require'lualine'.setup {
        -- options = {
          -- icons_enabled = true,
          -- theme = 'auto',
          -- component_separators = { left = '', right = ''},
          -- section_separators = { left = '', right = ''},
          -- disabled_filetypes = {},
          -- always_divide_middle = true,
        -- },
        -- sections = {
          -- lualine_a = {'mode'},
          -- lualine_b = {'branch', 'diff', 'diagnostics'},
          -- lualine_c = {'filename'},
          -- lualine_x = {'encoding', 'fileformat', 'filetype'},
          -- lualine_y = {'progress'},
          -- lualine_z = {'location'}
        -- },
        -- inactive_sections = {
          -- lualine_a = {},
          -- lualine_b = {},
          -- lualine_c = {'filename'},
          -- lualine_x = {'location'},
          -- lualine_y = {},
          -- lualine_z = {}
        -- },
        -- tabline = {},
        -- extensions = {}
      -- }
    -- end
	-- }

  --[===[
  use { -- A neovim tabline plugin.
		'romgrk/barbar.nvim',
		config = [[ require('plugins/barbar_nvim') ]]
	}
  --]===]

  -- use {
  --   'kdheepak/tabline.nvim',
  --   config = function()
  --     require'tabline'.setup {
  --       -- Defaults configuration options
  --       enable = true,
  --       options = {
  --       -- If lualine is installed tabline will use separators configured in lualine by default.
  --       -- These options can be used to override those settings.
  --         section_separators = {'', ''},
  --         component_separators = {'', ''},
  --         max_bufferline_percent = 66, -- set to nil by default, and it uses vim.o.columns * 2/3
  --         show_tabs_always = false, -- this shows tabs only when there are more than one tab or if the first tab is named
  --         show_all_buffers = false, -- Ony shows visible buffers in sections aka tabs
  --         show_devicons = true, -- this shows devicons in buffer section
  --         show_bufnr = false, -- this appends [bufnr] to buffer section,
  --         show_filename_only = true, -- shows base filename only instead of relative path in filename
  --       }
  --     }
  --     vim.cmd[[
  --       set guioptions-=e " Use showtabline in gui vim
  --       set sessionoptions+=tabpages,globals " store tabpages and globals in session
  --     ]]
  --   end,
  --   requires = { { 'hoob3rt/lualine.nvim', opt=true }, {'kyazdani42/nvim-web-devicons', opt = true} }
  -- }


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

  -- use {
  --   -- Vim Sidebar
  --   'sidebar-nvim/sidebar.nvim',
  --   config = function()
  --     local sidebar = require("sidebar-nvim")
  --     local opts = {open = true}
  --     sidebar.setup(opts)
  --   end
  -- }

  -- ============================================================================ "
  -- ===                                 Unicode.                             === "
  -- ============================================================================ "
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
    use {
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
    }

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

  -- Automatically set up your configuration after cloning packer.nvim
  -- Put this at the end after all plugins
  if packer_bootstrap then
    require('packer').sync()
  end
end,
config = {
  display = {
    open_fn = require('packer.util').float,
  }
}})

--
--
-- require('ltex')
--
--
--
