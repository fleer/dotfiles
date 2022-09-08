local cmd = vim.cmd -- to execute Vim commands e.g. cmd('pwd')
local fn = vim.fn -- to call Vim functions e.g. fn.bufnr()
local g = vim.g -- a table to access global variables
local opt = vim.opt -- to opt.options
local api = vim.api -- to execute vim api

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
api.nvim_command([[
 autocmd TextYankPost * if v:event.operator ==# 'y' | call system('/mnt/c/Windows/System32/clip.exe',@0) | endif
]])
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

opt.number = true -- Show line numbers
opt.relativenumber = true -- Show relative numbers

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
opt.termguicolors = true -- True color support

-- Set floating window to be slightly transparent
opt.winbl = 10


-- ============================================================================ "
-- ===                             KEY MAPPINGS                             === "
-- ============================================================================ "

local function map(mode, lhs, rhs, opts)
  local options = { noremap = true }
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
-- map('', '<C-i>', ':exec "normal i".nr2char(getchar())."\\e"<CR>')
-- map('', '<C-a>', ':exec "normal a".nr2char(getchar())."\\e"<CR>')

-- === Move selection up or down ===
api.nvim_command([[
vnoremap J :m '>+1<cr>gv=gv'
vnoremap K :m '>-2<cr>gv=gv'
]])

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
api.nvim_command(':command Md2pdf !pandoc % -o %:r.pdf --from markdown --template eisvogel --listings --pdf-engine=xelatex')

-- api.nvim_commant(':command languageserver_capabilities :lua print(vim.inspect(vim.lsp.buf_get_clients()[1].resolved_capabilities))')

-- ============================================================================ "
-- ===                              Plugins                                 === "
-- ============================================================================ "

-- cmd 'colorscheme nord'
require("config")
require("utils")
require("plugins").setup()
