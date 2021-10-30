scriptencoding utf-8

set nocompatible
filetype plugin on
syntax on

"let g:python3_host_prog='/usr/bin/python3'

set encoding=UTF-8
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

" Disable line/column number in status line
" Shows up in preview window when airline is disabled if not
set noruler

" Better display for messages
set cmdheight=1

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
" ===                                 Startify                             === "
" ============================================================================ "
"" returns all modified files of the current git repo
" `2>/dev/null` makes the command fail quietly, so that when we are not
" in a git repo, the list will be empty
function! s:gitModified()
    let files = systemlist('git ls-files -m 2>/dev/null')
    return map(files, "{'line': v:val, 'path': v:val}")
endfunction

" same as above, but show untracked files, honouring .gitignore
function! s:gitUntracked()
    let files = systemlist('git ls-files -o --exclude-standard 2>/dev/null')
    return map(files, "{'line': v:val, 'path': v:val}")
endfunction

let g:startify_bookmarks = [ {'c': '~/.config/nvim/init.vim'}, {'p': '~/.config/nvim/plugins.vim'}, '~/.zshrc', '~/Workspaces/master', '~/Workspaces/mp-tool', '~/Workspaces/Messdas' ]

let g:startify_lists = [
        \ { 'type': 'files',     'header': ['   MRU']            },
        \ { 'type': 'dir',       'header': ['   MRU '. getcwd()] },
        \ { 'type': 'sessions',  'header': ['   Sessions']       },
        \ { 'type': 'bookmarks', 'header': ['   Bookmarks']      },
        \ { 'type': function('s:gitModified'),  'header': ['   git modified']},
        \ { 'type': 'commands',  'header': ['   Commands']       },
        \ ]
"        \ { 'type': function('s:gitUntracked'), 'header': ['   git untracked']},

" ============================================================================ "
" ===                           PLUGIN SETUP                               === "
" ============================================================================ "
"
" Plugins are stored here
source ~/.config/nvim/plugins.vim
" Wrap in try/catch to avoid errors on initial install before plugin is available
try

" === telescope setup === "
"
" Find files using Telescope command-line sugar.
nnoremap <leader>ff <cmd>Telescope find_files<cr>
nnoremap <leader>fg <cmd>Telescope live_grep<cr>
nnoremap <leader>fb <cmd>Telescope buffers<cr>
nnoremap <leader>fh <cmd>Telescope help_tags<cr>
nnoremap <leader>fs <cmd>Telescope lsp_document_symbols<cr>
nnoremap <leader>fw <cmd>Telescope lsp_dynamic_workspace_symbols<cr>
nnoremap <leader>ft <cmd>:TodoTelescope<cr>

" === completion-nvim ===
set completeopt=menuone,noinsert,noselect
" Use <Tab> and <S-Tab> to navigate through popup menu
" inoremap <expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"

" === vim-vsnip ===
" Expand
imap <expr> <C-j>   vsnip#expandable()  ? '<Plug>(vsnip-expand)'         : '<C-j>'
smap <expr> <C-j>   vsnip#expandable()  ? '<Plug>(vsnip-expand)'         : '<C-j>'

" Expand or jump
imap <expr> <C-l>   vsnip#available(1)  ? '<Plug>(vsnip-expand-or-jump)' : '<C-l>'
smap <expr> <C-l>   vsnip#available(1)  ? '<Plug>(vsnip-expand-or-jump)' : '<C-l>'

" Jump forward or backward
imap <expr> <Tab>   vsnip#jumpable(1)   ? '<Plug>(vsnip-jump-next)'      : '<Tab>'
smap <expr> <Tab>   vsnip#jumpable(1)   ? '<Plug>(vsnip-jump-next)'      : '<Tab>'
imap <expr> <S-Tab> vsnip#jumpable(-1)  ? '<Plug>(vsnip-jump-prev)'      : '<S-Tab>'
smap <expr> <S-Tab> vsnip#jumpable(-1)  ? '<Plug>(vsnip-jump-prev)'      : '<S-Tab>'



" === NERDTree === "
" Yank path of file to clipboard: yy
"
" Show hidden files/directories
let g:NERDTreeShowHidden = 1

" Remove bookmarks and help text from NERDTree
let g:NERDTreeMinimalUI = 1

" Hide the Nerdtree status line to avoid clutter
let g:NERDTreeStatusline = ''

" Custom icons for expandable/expanded directories
let g:NERDTreeDirArrowExpandable = '⬏'
let g:NERDTreeDirArrowCollapsible = '⬎'

" Hide certain files and directories from NERDTree
let g:NERDTreeIgnore = ['^\.DS_Store$', '^tags$', '\.git$[[dir]]', '\.idea$[[dir]]', '\.sass-cache$', '^node_modules$']

" Quit when opened a file
" let NERDTreeQuitOnOpen=1
"
" " Toggle
noremap <silent> <C-b> :NERDTreeToggle<CR>
" " Close window if NERDTree is the last one
autocmd BufEnter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree()) | q | endif
" " Map to open current file in NERDTree and set size
nnoremap <leader>pv :NERDTreeFind<bar> :vertical resize 45<CR>

" NERDTree Syntax Highlight
" " Enables folder icon highlighting using exact match
let g:NERDTreeHighlightFolders = 1
" " Highlights the folder name
let g:NERDTreeHighlightFoldersFullName = 1
" " Color customization
let s:brown = "905532"
let s:aqua =  "3AFFDB"
let s:blue = "689FB6"
let s:darkBlue = "44788E"
let s:purple = "834F79"
let s:lightPurple = "834F79"
let s:red = "AE403F"
let s:beige = "F5C06F"
let s:yellow = "F09F17"
let s:orange = "D4843E"
let s:darkOrange = "F16529"
let s:pink = "CB6F6F"
let s:salmon = "EE6E73"
let s:green = "8FAA54"
let s:lightGreen = "31B53E"
let s:white = "FFFFFF"
let s:rspec_red = 'FE405F'
let s:git_orange = 'F54D27'
" " This line is needed to avoid error
let g:NERDTreeExtensionHighlightColor = {}
" " Sets the color of css files to blue
let g:NERDTreeExtensionHighlightColor['css'] = s:blue
" " This line is needed to avoid error
let g:NERDTreeExactMatchHighlightColor = {}
" " Sets the color for .gitignore files
let g:NERDTreeExactMatchHighlightColor['.gitignore'] = s:git_orange
" " This line is needed to avoid error
let g:NERDTreePatternMatchHighlightColor = {}
" " Sets the color for files ending with _spec.rb
let g:NERDTreePatternMatchHighlightColor['.*_spec\.rb$'] = s:rspec_red
" " Sets the color for folders that did not match any rule
let g:WebDevIconsDefaultFolderSymbolColor = s:beige
" " Sets the color for files that did not match any rule
let g:WebDevIconsDefaultFileSymbolColor = s:blue

" NERDTree Git Plugin
let g:NERDTreeGitStatusIndicatorMapCustom = {
    \ "Modified"  : "✹",
    \ "Staged"    : "✚",
    \ "Untracked" : "✭",
    \ "Renamed"   : "➜",
    \ "Unmerged"  : "═",
    \ "Deleted"   : "✖",
    \ "Dirty"     : "✗",
    \ "Clean"     : "✔︎",
    \ 'Ignored'   : '☒',
    \ "Unknown"   : "?"
    \ }

" === Undo Tree === "
" set undodir=~/.config/nvim/undodir " set undotree file directory
set undofile " set undotree to save to file
" " Map show undo tree
nnoremap <leader>u :UndotreeShow<CR>

" Wrap in try/catch to avoid errors on initial install before plugin is available
try

" === Vim airline ==== "
" Enable extensions
let g:airline_extensions = ['branch', 'tagbar', 'term']

" Update section z to just have line number
" let g:airline_section_z = airline#section#create(['linenr'])

" Do not draw separators for empty sections (only for the active window) >
let g:airline_skip_empty_sections = 1

" Smartly uniquify buffers names with similar filename, suppressing common parts of paths.
let g:airline#extensions#tabline#formatter = 'unique_tail'

" Custom setup that removes filetype/whitespace from default vim airline bar
let g:airline#extensions#default#layout = [['a', 'b', 'c'], ['x', 'z', 'warning', 'error']]

" Disable vim-airline in preview mode
let g:airline_exclude_preview = 1

" Enable powerline fonts
let g:airline_powerline_fonts = 1

" Enable caching of syntax highlighting groups
let g:airline_highlighting_cache = 1

" Define custom airline symbols
if !exists('g:airline_symbols')
  let g:airline_symbols = {}
endif

" Don't show git changes to current file in airline
let g:airline#extensions#hunks#enabled=0

catch
  echo 'Airline not installed. It should work after running :PlugInstall'
endtry

" === echodoc === "
" Enable echodoc on startup
let g:echodoc#enable_at_startup = 1

" === vim-javascript === "
" Enable syntax highlighting for JSDoc
let g:javascript_plugin_jsdoc = 1

" === javascript-libraries-syntax === "
let g:used_javascript_libs = 'underscore,requirejs,chai,jquery'

"jonsmithers / vim-html-template-literals
" (Experimental) Enable html syntax inside all template literals
"let g:htl_all_templates = 1

" === Signify === "
let g:signify_sign_delete = '-'

" === Vim-LaTeX === "
let g:vimtex_view_method = 'zathura'
let g:vimtex_fold_enabled = 1
let g:vimtex_complete_close_braces = 1
let g:vimtex_compiler_progname = 'nvr'
let g:tex_flavor = 'latex'

" === vimwiki === "

" Only files in vimwiki folder are seen as vimwiki
" let g:vimwiki_ext2syntax = {}
" Use template script for vimwiki
au BufNewFile ~/vimwiki/diary/*.wiki :silent 0r !~/.config/nvim/bin/generate-vimwiki-diary-template '%'

let g:vimwiki_list = [{'path': '/mnt/m/Documents/Notes/',
                      \ 'syntax': 'markdown', 'ext': '.md',
                      \ 'nested_syntaxes': {'python': 'python', 'c++': 'cpp', 'js':'javascript', 'html':'html', 'bash':'bash', 'yaml':'yaml', 'dockerfile':'dockerfile'},
                      \ 'links_space_char': '_'}]

let g:vimwiki_auto_header = 1
let g:vimwiki_markdown_link_ext = 1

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

au BufRead,BufNewFile *.wiki set filetype=vimwiki
":autocmd FileType vimwiki map d :VimwikiMakeDiaryNote
function! ToggleCalendar()
  execute ":Calendar"
  if exists("g:calendar_open")
    if g:calendar_open == 1
      execute "q"
      unlet g:calendar_open
    else
      g:calendar_open = 1
    end
  else
    let g:calendar_open = 1
  end
endfunction
:autocmd FileType vimwiki map <leader>c :call ToggleCalendar()<CR>

" Ignore markdown files
let g:vimwiki_global_ext = 0

" === vim-stay === "
" store and restore the last folds by `:mkview` and `:loadview`.
set viewoptions=cursor,folds,slash,unix

" === vim-indentguides === "
nmap <leader>ig :IndentLinesToggle<CR>
"let g:indentLine_char_list = ['|', '¦', '┆', '┊']
"let g:indentLine_char = '┊'

endtry
" ============================================================================ "
" ===                                UI                                    === "
" ============================================================================ "

" Enable true color support
set termguicolors

" Editor theme
set background=dark
try
 " colorscheme gruvbox
 colorscheme OceanicNext
 " colorscheme Andromeda
catch
  colorscheme slate
endtry

" Set Search and Replace highlight color
set hlsearch
hi Search cterm=NONE ctermfg=grey ctermbg=blue

" Vim airline theme
let g:airline_theme='deus'
"let g:airline_theme='night_owl'

" Add custom highlights in method that is executed every time a colorscheme is sourced
" See https://gist.github.com/romainl/379904f91fa40533175dfaec4c833f2f for details
"function! MyHighlights() abort
"  " Hightlight trailing whitespace
"  highlight Trail ctermbg=red guibg=red
"  call matchadd('Trail', '\s\+$', 100)
"endfunction
"
"augroup MyColors
"  autocmd!
"  autocmd ColorScheme * call MyHighlights()
"augroup END

" Change vertical split character to be a space (essentially hide it)
set fillchars+=vert:.

" Set preview window to appear at bottom
set splitbelow

" Don't dispay mode in command line (airilne already shows it)
set noshowmode

" Set floating window to be slightly transparent
set winbl=10

" Make background transparent for many things
hi! Normal ctermbg=NONE guibg=NONE
hi! NonText ctermbg=NONE guibg=NONE
hi! LineNr ctermfg=NONE guibg=NONE
hi! SignColumn ctermfg=NONE guibg=NONE
hi! StatusLine guifg=#16252b guibg=#6699CC
hi! StatusLineNC guifg=#16252b guibg=#16252b

" Try to hide vertical spit and end of buffer symbol
hi! VertSplit gui=NONE guifg=#17252c guibg=#17252c
hi! EndOfBuffer ctermbg=NONE ctermfg=NONE guibg=#17252c guifg=#17252c

" Customize NERDTree directory
hi! NERDTreeCWD guifg=#99c794

" Make background color transparent for git changes
hi! SignifySignAdd guibg=NONE
hi! SignifySignDelete guibg=NONE
hi! SignifySignChange guibg=NONE

" Highlight git change signs
hi! SignifySignAdd guifg=#99c794
hi! SignifySignDelete guifg=#ec5f67
hi! SignifySignChange guifg=#c594c5

" Call method on window enter
augroup WindowManagement
  autocmd!
  autocmd WinEnter * call Handle_Win_Enter()
augroup END

" Change highlight group of preview window when open
function! Handle_Win_Enter()
  if &previewwindow
    setlocal winhighlight=Normal:MarkdownError
  endif
endfunction

" ============================================================================ "
" ===                             KEY MAPPINGS                             === "
" ============================================================================ "

" === Set local leader ===
let maplocalleader = ","
" === CHADtree shorcuts === "
" nnoremap <C-b> <cmd>CHADopen<cr>

"let g:chadtree_settings = {"keymap": {"v_split": "<m-v>", "h_split": "<m-x>"}}
"
" === Nerdtree shorcuts === "
"  <leader>n - Toggle NERDTree on/off
"noremap <silent> <C-b> :NERDTreeToggle<CR>

"  <leader>f - Opens current file location in NERDTree
" nmap <leader>f :NERDTreeFind<CR>

" " Map to open current file in NERDTree and set size
"nnoremap <leader>pv :NERDTreeFind<bar> :vertical resize 45<CR>

" === vim-better-whitespace === "
"   <leader>y - Automatically remove trailing whitespace
nmap <leader>y :StripWhitespace<CR>

" === Search shorcuts === "
"   <leader>h - Find and replace
"   <leader>/ - Claer highlighted search terms while preserving history
map <leader>h :%s###<left><left>
nmap <silent> <leader>/ :nohlsearch<CR>

" === vim-jsdoc shortcuts ==="
" Generate jsdoc for function under cursor
nmap <leader>z :JsDoc<CR>

" Delete current visual selection and dump in black hole buffer before pasting
" Used when you want to paste over something without it getting copied to
" Vim's default buffer
"vnoremap <leader>p "_dP

" === Inser one single character in normal mode ===
nnoremap <C-i> :exec "normal i".nr2char(getchar())."\e"<CR>
nnoremap <C-s> :exec "normal a".nr2char(getchar())."\e"<CR>

" ============================================================================ "
" ===                                 Unicode.                             === "
" ============================================================================ "
let g:Unicode_ShowPreviewWindow = 1
nmap ga <Plug>(UnicodeGA)
nmap <leader>fu <Plug>(UnicodeFuzzy)

" ============================================================================ "
" ===                                 Presenting.                          === "
" ============================================================================ "
au FileType markdown let b:presenting_slide_separator = '\v(^|\n)-{3,}'

" ============================================================================ "
" ===                                 Pandoc.                              === "
" ============================================================================ "
let g:pandoc#filetypes#handled = ["pandoc", "markdown"]
let g:pandoc#filetypes#pandoc_markdown = 0

" Command for creating reveal.js slides
" If you want your lists to display incrementally (one item at a time), use the -i option."
" With all HTML slide formats, the --self-contained option can be used to produce a single file that contains all of the data necessary to display the slide show, including linked scripts, stylesheets, images, and videos.


:command CreateSlides Pandoc revealjs -s --mathjax -V theme=white -V revealjs-url=https://unpkg.com/reveal.js@3.9.2/
:command CreateSlidesProd Pandoc revealjs -s --mathjax --self-contained -V theme=white -V revealjs-url=https://unpkg.com/reveal.js@3.9.2/
":command CreateSlides Pandoc slidy -s --mathjax

" ============================================================================ "
" ===                                 Tagbar.                              === "
" ============================================================================ "
nmap <F8> :TagbarToggle<CR>
" If the ctags executable is not installed in one of the directories in
" your $PATH environment variable you have to set the g:tagbar_ctags_bin
" variable, see the documentation for more info.
"
" ============================================================================ "
" ===                                 Quick-Scope.                              === "
" ============================================================================ "
"
" Trigger a highlight in the appropriate direction only when pressing these keys:
let g:qs_highlight_on_keys = ['f', 'F', 't', 'T']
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

" Set backups
if has('persistent_undo')
  set undofile
  set undolevels=3000
  set undoreload=10000
endif
"set backupdir=~/.config/nvim/backups,. " Don't put backups in current dir
"set directory=~/.config/nvim/swaps,.
if exists('&undodir')
  set undodir=~/.config/nvim/undo,.
endif
"set backup
"set noswapfile

" Reload icons after init source
if exists('g:loaded_webdevicons')
  call webdevicons#refresh()
endif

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

" vim-pydocstring
let g:pydocstring_formatter = 'google'
let g:pydocstring_doq_path = '$HOME/.local/bin/doq'

" List Todos
command! -bar LocalTodo :lvimgrep /\v\CTODO|FIXME|HACK|DEV/g % <bar> "normal <F4>

" Own syntax highlighting for html files so that rumo-script is recognized as js
" code
"au BufNewFile,BufRead *.html set filetype=javascript
"Save/Load Fold
"set foldmethod=manual
"augroup AutoSaveFolds
"  autocmd!
"  autocmd Filetype javascript BufWinLeave *.* mkview
"  autocmd Filetype javascript BufWinEnter *.* silent loadview
"  autocmd Filetype html BufWinLeave *.* mkview
"  autocmd Filetype html BufWinEnter *.* silent loadview
"augroup END
"
