-- ============================================================================ "
-- ===                            General Config                            === "
-- ============================================================================ "

vim.opt.encoding = "UTF-8"
vim.opt.fileformat = "unix"
-- Highlight current cursor line
vim.opt.cursorline = true
-- Yank and paste with the system clipboard
vim.opt.clipboard = "unnamedplus"
-- Hides buffers instead of closing them
vim.opt.hidden = true
-- Mouse Support
vim.opt.mouse = "a"
-- === TAB/Space settings ===
-- Insert spaces when TAB is pressed.
vim.opt.expandtab = true
-- Change number of spaces that a <Tab> counts for during editing ops
vim.opt.softtabstop = 2
-- Indentation amount for < and > commands.
vim.opt.shiftwidth = 2
-- See 8 lines at anytime above and below curser
vim.opt.scrolloff = 8
-- Set scrollback size
vim.opt.scrollback = 100000
-- Set number of characters per line to 80
vim.opt.textwidth = 80
-- do not wrap long lines by default
vim.opt.wrap = true
-- Don't highlight current cursor line
--vim.opt.nocursorline
-- Autovim.opt.to current directory
--vim.opt.autochdir
-- Hide cmdline when not in use
vim.opt.cmdheight = 0
-- Incremental (“live”) :substitute function
vim.opt.inccommand = "split"
-- ignore case when searching
-- vim.opt.ignorecase = true
-- if the search string has an upper case letter in it, the search will be case sensitive
-- vim.opt.smartcase = true
-- Automatically re-read file if a change was detected outside of vim
vim.opt.autoread = true
-- No swap file
vim.opt.swapfile = false

-- Treesitter based folding
vim.opt.foldenable = true
vim.opt.foldlevel = 20
vim.opt.foldmethod = "expr"
-- Default treesitter for folding
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldtext = ""
vim.opt.foldcolumn = "0"
vim.opt.fillchars:append({ fold = " " })

-- ============================================================================ "
-- ===                               Development                            === "
-- ============================================================================ "

-- Ignore folders and files when searching via vimgrep
vim.opt.wildignore = "*/node_modules/**,*/.git/**,*/dist/**,*/build/**,*.venv/**"

-- Add jinja filetype
vim.filetype.add({
  extension = {
    jinja = "jinja",
    jinja2 = "jinja",
    j2 = "jinja",
  },
})

-- Add docker compose filetype
vim.filetype.add({
  pattern = {
    [".*-compose.yml"] = "yaml.docker-compose",
    [".*-compose.yaml"] = "yaml.docker-compose",
  },
})
-- ============================================================================ "
-- ===                               Completion                             === "
-- ============================================================================ "

-- prevent the built-in vim.lsp.completion autotrigger from selecting the first item
-- menuone - Use the popup menu also when there is only one match. Useful when there is additional information about the match, e.g., what file it comes from.
-- noselect - Same as “noinsert”, except that no menu item is pre-selected. If both “noinsert” and “noselect” are present, “noselect” has precedence.
-- popup - Show extra information about the currently selected completion in a popup window. Only works in combination with “menu” or “menuone”. Overrides “preview”.

vim.opt.completeopt = { "menuone", "noselect", "popup" }

-- ============================================================================ "
-- ===                                UI                                    === "
-- ============================================================================ "
vim.opt.showcmd = true
vim.opt.number = true -- Show line numbers
vim.opt.relativenumber = true -- Show relative numbers

-- Enable true color support
vim.opt.termguicolors = true -- True color support

-- Set floating window to be slightly transparent
vim.opt.winbl = 10

-- Set window border to rounded
vim.opt.winborder = "rounded"
vim.opt.pumborder = vim.o.winborder

-- Virtual Lines for Diagnostic
vim.diagnostic.config({ virtual_lines = { current_line = true } })

-- === Set local leader ===
vim.g.maplocalleader = ","

-- Don't display ~ at the beginning of empty lines
vim.opt.fillchars = "eob: "

package.path = package.path .. ";" .. vim.fn.expand("$HOME") .. "/.luarocks/share/lua/5.1/?/init.lua;"
package.path = package.path .. ";" .. vim.fn.expand("$HOME") .. "/.luarocks/share/lua/5.1/?.lua;"

-- === Set colorscheme ===
vim.cmd.colorscheme("catppuccin")
