scriptencoding utf-8

set nocompatible
filetype plugin on
syntax on

"let g:python3_host_prog='/usr/bin/python3'

set encoding=UTF-8
set fileformat=unix
" Yank and paste with the system clipboard
set clipboard=unnamedplus

" WSL yank support
let s:clip = '/mnt/c/Windows/System32/clip.exe'  " change this path according to your mount point
if executable(s:clip)
    augroup WSLYank
        autocmd!
        autocmd TextYankPost * if v:event.operator ==# 'y' | call system(s:clip, @0) | endif
    augroup END
endif

" Hides buffers instead of closing them
set hidden

" Mouse Support
set mouse=a

" === TAB/Space settings === "
" Insert spaces when TAB is pressed.
set expandtab

" Change number of spaces that a <Tab> counts for during editing ops
set softtabstop=2

" Indentation amount for < and > commands.
set shiftwidth=2

" See 8 lines at anytime above and below curser
set scrolloff=8

" Set number of characters per line to 80
set textwidth=80

" do not wrap long lines by default
"set nowrap

" Don't highlight current cursor line
"set nocursorline

" Autoset to current directory
"set autochdir

" Better display for messages
set cmdheight=1

" Incremental (“live”) :substitute function
set inccommand=split

" === Completion Settings === "

" Don't give completion messages like 'match 1 of 2'
" or 'The only match'
set shortmess+=c

set number relativenumber

augroup numbertoggle
  autocmd!
  autocmd BufEnter,FocusGained,InsertLeave * set relativenumber
  autocmd BufLeave,FocusLost,InsertEnter   * set norelativenumber
augroup END

" ============================================================================ "
" ===                           PLUGIN SETUP                               === "
" ============================================================================ "
"

" check whether vim-plug is installed and install it if necessary
let plugpath = expand('<sfile>:p:h'). '/autoload/plug.vim'
if !filereadable(plugpath)
    if executable('curl')
        let plugurl = 'https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
        call system('curl -fLo ' . shellescape(plugpath) . ' --create-dirs ' . plugurl)
        if v:shell_error
            echom "Error downloading vim-plug. Please install it manually.\n"
            exit
        endif
    else
        echom "vim-plug not installed. Please install it manually or install curl.\n"
        exit
    endif
endif

call plug#begin('~/.config/nvim/plugged')

" === Editing Plugins === "
source ~/.config/nvim/plugins/indentLine.vim "indent guides
source ~/.config/nvim/plugins/vim-endwise.vim " auto-end certain structures
" source ~/.config/nvim/plugins/auto-pairs.vim " auto-close plugin
Plug 'windwp/nvim-autopairs' " auto-clonse pugin -> configured in setup.lua
Plug 'akinsho/toggleterm.nvim' " Toggle Terminal on CTRL-t
source ~/.config/nvim/plugins/vim-commentary.vim " Commenting
source ~/.config/nvim/plugins/nvim-treesitter.vim " Intellisense Engine via tree-sitter
source ~/.config/nvim/plugins/cmp-nvim-lsp.vim " Autocomplete
Plug 'pwntester/octo.nvim'
" Plug 'romgrk/barbar.nvim'
source ~/.config/nvim/plugins/ranger.vim
source ~/.config/nvim/plugins/nvim-lspconfig.vim " Language Server
source ~/.config/nvim/plugins/navigator.vim " Language Navigation
source ~/.config/nvim/plugins/vim-vsnip.vim " Code Snippets
source ~/.config/nvim/plugins/friendly-snippets.vim " Predefined snippets
source ~/.config/nvim/plugins/vim-dodge.vim " DocStrings
source ~/.config/nvim/plugins/simplyFold.vim " Python folding
source ~/.config/nvim/plugins/Nvim-R.vim " R language
source ~/.config/nvim/plugins/vim-surround.vim
source ~/.config/nvim/plugins/targets.vim
source ~/.config/nvim/plugins/diffview.vim " Diffview for git
" source ~/.config/nvim/plugins/vim-sneak.vim " Sneak to word with s{char}{char}
source ~/.config/nvim/plugins/vim-easymotion.vim " Move easy to words
source ~/.config/nvim/plugins/vimtex.vim " LaTeX
source ~/.config/nvim/plugins/vim-fugitive.vim " Fugitive
source ~/.config/nvim/plugins/gitsigns.vim " Git Gutter in pure lua
source ~/.config/nvim/plugins/vimwiki.vim " vimwiki
source ~/.config/nvim/plugins/tagbar.vim " Tagbar
source ~/.config/nvim/plugins/telescope.vim " Fuzzy finder
source ~/.config/nvim/plugins/todo-comments.vim " TODO Highlight
" source ~/.config/nvim/plugins/nerdtree.vim " NERD-Tree File explorer
source ~/.config/nvim/plugins/vim-airline.vim " Customized vim status line
source ~/.config/nvim/plugins/colorschemes.vim " Colorschemes
Plug 'powerman/vim-plugin-AnsiEsc' " Improved AnsiEsc.vim
source ~/.config/nvim/plugins/vim-better-whitespace.vim " This plugin causes trailing whitespace to be highlighted in red.
source ~/.config/nvim/plugins/presenting.vim
source ~/.config/nvim/plugins/vim-pandoc.vim " Pandoc
Plug 'ekalinin/Dockerfile.vim' " Dockerfile Syntax Highlight
Plug 'norcalli/nvim-colorizer.lua' " nvim-colorizer is a high-performance color highlighter for Neovim which has no external dependencies.
Plug 'mg979/vim-visual-multi' " Multi Cursor
source ~/.config/nvim/plugins/quick-scope.vim "An always-on highlight for a unique character in every word on a line to help you use f, F and family.
Plug 'ryanoasis/vim-devicons' " Icons
Plug 'tpope/vim-unimpaired' " Quick navigation through quickfix list
source ~/.config/nvim/plugins/unicode.vim " Unicode
source ~/.config/nvim/plugins/vim-test.vim " A Vim wrapper for running tests on different granularities.
source ~/.config/nvim/plugins/vim-css-color.vim " Show CSS Colors
source ~/.config/nvim/plugins/csv.vim " Handle .csv Files

" Plug 'stevearc/vim-arduino' Arduino

" Initialize plugin system
call plug#end()

" ============================================================================ "
" ===                                UI                                    === "
" ============================================================================ "

" Enable true color support
set termguicolors

" Editor theme
" set background=dark
try
 " colorscheme OceanicNext
 colorscheme dracula
catch
  colorscheme slate
endtry

" Set preview window to appear at bottom
set splitbelow

" Set floating window to be slightly transparent
set winbl=10

" ============================================================================ "
" ===                             KEY MAPPINGS                             === "
" ============================================================================ "

" === Set local leader ===
let maplocalleader = ","

" === Search shorcuts === "
"   <leader>h - Find and replace
"   <leader>/ - Claer highlighted search terms while preserving history
map <leader>h :%s###<left><left>
nmap <silent> <leader>/ :nohlsearch<CR>

" === Inser one single character in normal mode ===
nnoremap <C-i> :exec "normal i".nr2char(getchar())."\e"<CR>
nnoremap <C-s> :exec "normal a".nr2char(getchar())."\e"<CR>

"
" ============================================================================ "
" ===                                 Quickfix List                              === "
" ============================================================================ "

" When using `dd` in the quickfix list, remove the item from the quickfix list.
function! RemoveQFItem()
  let curqfidx = line('.') - 1
  let qfall = getqflist()
  call remove(qfall, curqfidx)
  call setqflist(qfall, 'r')
  execute curqfidx + 1 . "cfirst"
  :copen
endfunction
:command! RemoveQFItem :call RemoveQFItem()
" Use map <buffer> to only map dd in the quickfix window. Requires +localmap
autocmd FileType qf map <buffer> dd :RemoveQFItem<cr>

" Clear Quickfix list
nnoremap <leader>q <cmd>call setqflist([])<cr>

" ============================================================================ "
" ===                                 MISC.                                === "
" ============================================================================ "

" Automaticaly close nvim if NERDTree is only thing left open
" autocmd bufenter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree()) | q | endif

" === Search === "
" ignore case when searching
set ignorecase

" if the search string has an upper case letter in it, the search will be case sensitive
set smartcase

" Automatically re-read file if a change was detected outside of vim
set autoread

" Enable line numbers
set number

set noswapfile

" Reload icons after init source
if exists('g:loaded_webdevicons')
  call webdevicons#refresh()
endif

" Lua
" Lua syntax highlighting inside .vim files by putting
let g:vimsyn_embed = 'l'

" Spellcheck on for tex
au BufNewFile,BufRead *.tex set spell
au BufNewFile,BufRead *.tex set textwidth=90
au BufNewFile,BufRead *.tex set foldmethod=expr
au BufNewFile,BufRead *.tex nnoremap <F12> :VimtexTocToggle<CR>

" Spellcheck for Markdown
au BufNewFile,BufRead *.md set spell
au BufNewFile,BufRead *.md set filetype=markdown
au BufNewFile,BufRead *.md set syntax=markdown

" Markdown
let g:markdown_fenced_languages = ['html',  'css', 'Dockerfile', 'yaml', 'javascript', 'js=javascript', 'json=javascript', 'sql', 'python', 'r', 'bash', 'ruby', 'sass', 'xml']
let g:markdown_syntax_conceal = 0

" Python
autocmd BufRead,BufNewFile *.py let python_highlight_all=1

" Command for formating json
:command JSONFORMAT %!python -m json.tool
