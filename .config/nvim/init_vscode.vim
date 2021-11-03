scriptencoding utf-8

set nocompatible
filetype plugin on
syntax on

" ============================================================================ "
" ===                               PLUGINS                                === "
" ============================================================================ "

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


"Surround.vim is all about 'surroundings': parentheses, brackets, quotes, XML tags, and more.
"The plugin provides mappings to easily delete, change and add such surroundings in pairs.
"It's easiest to explain with examples. Press cs"' inside
" Hello world!"
"to change it to
" 'Hello world!'
" Now press cs'<q> to change it to
" <q>Hello world!</q>
Plug 'tpope/vim-surround'


" Vim plugin that provides additional text objects
" To change the text in the next pair of parentheses, use the cin) command
Plug 'wellle/targets.vim'

"Sneak is invoked with s followed by exactly two characters:
"
"s{char}{char}
"Type sab to move the cursor immediately to the next instance of the text
""ab".
"Additional matches, if any, are highlighted until the cursor is moved.
"Type ; to go to the next match (or s again, if s_next is enabled; see :help sneak).
"Type 3; to skip to the third match from the current position.
"Type ctrl-o or `` to go back to the starting point.
"This is a built-in Vim motion; Sneak adds to Vim's jumplist only on s invocation—not repeats—so you can abandon a trail of ; or , by a single ctrl-o or ``.
"Type s<Enter> at any time to repeat the last Sneak-search.
"Type S to search backwards.
Plug 'justinmk/vim-sneak'

"Usage example for the base features
"<cursor>Lorem ipsum dolor sit amet.
"Type <Leader><Leader>w(<Plug>(easymotion-w)) to trigger the word motion w.
"When the motion is triggered, the text is updated (no braces are actually
"added, the text is highlighted in red by default):
"
"<cursor>Lorem {a}psum {b}olor {c}it {d}met.
"Press c to jump to the beginning of the word 'sit\:
"
"Lorem ipsum dolor <cursor>sit amet.
"Similarly, if you're looking for an 'o', you can use the f motion. Type
"<Leader><Leader>fo, and all 'o' characters are highlighted:
"
"<cursor>L{a}rem ipsum d{b}l{c}r sit amet.
"Press b to jump to the second 'o':
"
"Lorem ipsum d<cursor>olor sit amet.

Plug 'asvetliakov/vim-easymotion', Cond(exists('g:vscode'), { 'as': 'vsc-easymotion' })

" === Git Plugins === "
Plug 'tpope/vim-fugitive'

" === vimwiki === "
Plug 'vimwiki/vimwiki'
"
" This plugin causes trailing whitespace to be highlighted in red.
"Plug 'bronson/vim-trailing-whitespace'
Plug 'ntpeters/vim-better-whitespace'

" Multi Cursor
Plug 'mg979/vim-visual-multi'

" Quick navigation through quickfix list
Plug 'tpope/vim-unimpaired'

"Plug 'unblevable/quick-scope'
"highlight QuickScopePrimary guifg='#afff5f' gui=underline ctermfg=155 cterm=underline
"highlight QuickScopeSecondary guifg='#5fffff' gui=underline ctermfg=81 cterm=underline

" Initialize plugin system
call plug#end()

" See 8 lines at anytime above and below curser
set scrolloff=8

" Set number of characters per line to 80
set textwidth=80

" === vimwiki === "

" Only files in vimwiki folder are seen as vimwiki
" let g:vimwiki_ext2syntax = {}
" Use template script for vimwiki
au BufNewFile ~/vimwiki/diary/*.wiki :silent 0r !~/.config/nvim/bin/generate-vimwiki-diary-template '%'

let g:vimwiki_list = [{'path': '/mnt/m/Documents/Notes/',
                      \ 'syntax': 'markdown', 'ext': '.md',
                       \ 'nested_syntaxes': {'python': 'python', 'c++': 'cpp', 'js':'javascript', 'html':'html', 'bash':'bash', 'yaml':'yaml', 'dockerfile':'dockerfile'}}]

" let g:vimwiki_list = [{'path': '/vimwiki/',
"                       \ 'syntax': 'default', 'ext': '.wiki',
"                        \ 'nested_syntaxes': {'python': 'python', 'c++': 'cpp', 'js':'javascript', 'html':'html'}}]
"let g:vimwiki_list = [{'path': '~/vimwiki/',
"                       \ 'nested_syntaxes': {'python': 'python', 'c++': 'cpp', 'js':'javascript', 'html':'html'}}]

"pretty links
hi VimwikiLink term=underline ctermfg=cyan guifg=cyan gui=underline

" Spellcheck for vimwiki
au BufNewFile,BufRead *.wiki set spell

" Autochange dir for vimwiki do enable denite search
au BufNewFile,BufRead *.vimwiki set autochdir

" Ignore markdown files
let g:vimwiki_global_ext = 0

" ============================================================================ "
" ===                             KEY MAPPINGS                             === "
" ============================================================================ "

"Commentary
xmap gc  <Plug>VSCodeCommentary
nmap gc  <Plug>VSCodeCommentary
omap gc  <Plug>VSCodeCommentary
nmap gcc <Plug>VSCodeCommentaryLine

" === vim-better-whitespace === "
"   <leader>y - Automatically remove trailing whitespace
nmap <leader>y :StripWhitespace<CR>

" === Search shorcuts === "
"   <leader>h - Find and replace
"   <leader>/ - Claer highlighted search terms while preserving history
map <leader>h :%s###<left><left>
nmap <silent> <leader>/ :nohlsearch<CR>

" === Inser one single character in normal mode ===
nnoremap <C-i> :exec "normal i".nr2char(getchar())."\e"<CR>
nnoremap <C-s> :exec "normal a".nr2char(getchar())."\e"<CR>
