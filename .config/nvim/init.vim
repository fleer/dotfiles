scriptencoding utf-8

set nocompatible
filetype plugin on
syntax on

"let g:python3_host_prog='/usr/bin/python3'

set guifont=Fira\ Code\ Medium:h14

set encoding=UTF-8
" Yank and paste with the system clipboard
set clipboard=unnamedplus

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

command! Nindent set expandtab softtabstop=2 shiftwidth=2

command! Jindent set noet ci pi sts=0 sw=4 ts=4 list lcs=tab:\¦\ 

" See 8 lines at anytime above and below curser
set scrolloff=8

" Special Treatment for javascript files
"au BufNewFile,BufRead *.js set noet ci pi sts=0 sw=4 ts=4

" Indent guides
"au BufNewFile,BufRead *.js set list lcs=tab:\¦\ 

" Workaround for broken syntax highlighting in html files with rumo-script
au BufNewFile,BufRead *.html set syntax=javascript

" Set number of characters per line to 80
" set textwidth=80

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


" === FZF setup ="

"" An action can be a reference to a function that processes selected lines
"function! s:build_quickfix_list(lines)
"  call setqflist(map(copy(a:lines), '{ "filename": v:val }'))
"  copen
"  cc
"endfunction

"let g:fzf_action = {
"  \ 'ctrl-q': function('s:build_quickfix_list'),
"  \ 'ctrl-t': 'tab split',
"  \ 'ctrl-x': 'split',
"  \ 'ctrl-v': 'vsplit' }

"" Default fzf layout
"" - Popup window
"let g:fzf_layout = { 'window': { 'width': 0.9, 'height': 0.8 } }

"" - down / up / left / right
"" let g:fzf_layout = { 'down': '80%' }

"" - Window using a Vim command
"" let g:fzf_layout = { 'window': 'enew' }
"" let g:fzf_layout = { 'window': '-tabnew' }
"" let g:fzf_layout = { 'window': '10new' }

"" Customize fzf colors to match your color scheme
"" - fzf#wrap translates this to a set of `--color` options
"let g:fzf_colors =
"\ { 'fg':      ['fg', 'Normal'],
"  \ 'bg':      ['bg', 'Normal'],
"  \ 'hl':      ['fg', 'Comment'],
"  \ 'fg+':     ['fg', 'CursorLine', 'CursorColumn', 'Normal'],
"  \ 'bg+':     ['bg', 'CursorLine', 'CursorColumn'],
"  \ 'hl+':     ['fg', 'Statement'],
"  \ 'info':    ['fg', 'PreProc'],
"  \ 'border':  ['fg', 'Ignore'],
"  \ 'prompt':  ['fg', 'Conditional'],
"  \ 'pointer': ['fg', 'Exception'],
"  \ 'marker':  ['fg', 'Keyword'],
"  \ 'spinner': ['fg', 'Label'],
"  \ 'header':  ['fg', 'Comment'] }

"" Enable per-command history
"" - History files will be stored in the specified directory
"" - When set, CTRL-N and CTRL-P will be bound to 'next-history' and
""   'previous-history' instead of 'down' and 'up'.
"let g:fzf_history_dir = '~/.local/share/fzf-history'==''

"  "nnoremap <silent> <leader>p :Files<CR>
"  nnoremap <silent> <C-p> :Files<CR>
"  nnoremap <silent> <C-f> :Rg<CR>
"  nnoremap <silent> <leader>; :Buffers<CR>
"  nnoremap <silent> <leader>w :Windows<CR>
"  nnoremap <silent> <leader>' :BLines<CR>
"  nnoremap <silent> <leader>o :BTags<CR>
"  nnoremap <silent> <leader>O :Tags<CR>
"  nnoremap <silent> <leader>? :History<CR>
"  nnoremap <silent> <leader>/ :execute 'Ag ' . input('Ag/')<CR>
"  nnoremap <silent> <leader>. :AgIn 

"  nnoremap <silent> K :call SearchWordWithAg()<CR>
"  vnoremap <silent> K :call SearchVisualSelectionWithAg()<CR>
"  nnoremap <silent> <leader>gl :Commits<CR>
"  nnoremap <silent> <leader>ga :BCommits<CR>
"  nnoremap <silent> <leader>ft :Filetypes<CR>

"  imap <C-x><C-f> <plug>(fzf-complete-file-ag)
"  imap <C-x><C-l> <plug>(fzf-complete-line)

" === Coc.nvim === "
" use <tab> for trigger completion and navigate to next complete item
"
" function! s:check_back_space() abort */
"   let col = col('.') - 1 */
"   return !col || getline('.')[col - 1]  =~ '\s' */
" endfunction */
"
" inoremap <silent><expr> <tab> */
"       \ pumvisible() ? "\<C-n>" : */
"       \ <SID>check_back_space() ? "\<tab>" : */
"       \ coc#refresh() */

" Use <c-space> to trigger completion.
if has('nvim')
  inoremap <silent><expr> <c-space> coc#refresh()
else
  inoremap <silent><expr> <c-@> coc#refresh()
endif

"Close preview window when completion is done.
autocmd! CompleteDone * if pumvisible() == 0 | pclose | endif

" Some servers have issues with backup files, see #649
set nobackup
set nowritebackup

" You will have bad experience for diagnostic messages when it's default 4000.
set updatetime=300

" coc-prettier
command! -nargs=0 Prettier :CocCommand prettier.formatFile
"<leader>f for range format.
vmap <leader>f  <Plug>(coc-format-selected)
nmap <leader>f  <Plug>(coc-format-selected)

" nmap <silent> <leader>dd <Plug>(coc-definition)
" nmap <silent> <leader>dr <Plug>(coc-references)
" nmap <silent> <leader>dj <Plug>(coc-implementation)

" Use `[g` and `]g` to navigate diagnostics
nmap <silent> [g <Plug>(coc-diagnostic-prev)
nmap <silent> ]g <Plug>(coc-diagnostic-next)

" Remap keys for gotos
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

" Use K to show documentation in preview window
nnoremap <silent> K :call <SID>show_documentation()<CR>

function! s:show_documentation()
  if (index(['vim','help'], &filetype) >= 0)
    execute 'h '.expand('<cword>')
  else
    call CocAction('doHover')
  endif
endfunction

" Remap for do codeAction of selected region, ex: `<leader>aap` for current paragraph
 xmap <leader>a  <Plug>(coc-codeaction-selected)
 nmap <leader>a  <Plug>(coc-codeaction-selected)

"Use refactor action
" nmap <leader>r  <Plug>(coc-refactor)
" Add status line support, for integration with other plugin, checkout `:h coc-status`
set statusline^=%{coc#status()}%{get(b:,'coc_current_function','')}

" Highlight symbol under cursor on CursorHold
autocmd CursorHold * silent call CocActionAsync('highlight')

" coc-pairs
" disable autoclose of spacial characters for markdown
autocmd FileType markdown let b:coc_pairs_disabled = ['`']

" disable autoclose of spacial characters for vimwiki
autocmd FileType markdown let b:coc_pairs_disabled = ['`','(','[']

" === NeoSnippet === "
" Map <C-k> as shortcut to activate snippet if available
imap <C-k> <Plug>(neosnippet_expand_or_jump)
smap <C-k> <Plug>(neosnippet_expand_or_jump)
xmap <C-k> <Plug>(neosnippet_expand_target)

" Load custom snippets from snippets folder
let g:neosnippet#snippets_directory='~/.config/nvim/snippets'

" Hide conceal markers
let g:neosnippet#enable_conceal_markers = 0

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
let g:airline_extensions = ['branch', 'hunks', 'coc']

" Update section z to just have line number
let g:airline_section_z = airline#section#create(['linenr'])

" Do not draw separators for empty sections (only for the active window) >
let g:airline_skip_empty_sections = 1

" Smartly uniquify buffers names with similar filename, suppressing common parts of paths.
let g:airline#extensions#tabline#formatter = 'unique_tail'

" Custom setup that removes filetype/whitespace from default vim airline bar
let g:airline#extensions#default#layout = [['a', 'b', 'c'], ['x', 'z', 'warning', 'error']]

let airline#extensions#coc#stl_format_err = '%E{[%e(#%fe)]}'

let airline#extensions#coc#stl_format_warn = '%W{[%w(#%fw)]}'

" Configure error/warning section to use coc.nvim
let g:airline_section_error = '%{airline#util#wrap(airline#extensions#coc#get_error(),0)}'
let g:airline_section_warning = '%{airline#util#wrap(airline#extensions#coc#get_warning(),0)}'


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
" Use template script for vimwiki
au BufNewFile ~/vimwiki/diary/*.wiki :silent 0r !~/.config/nvim/bin/generate-vimwiki-diary-template '%'

let g:vimwiki_list = [{'path': '~/vimwiki/',
                      \ 'syntax': 'default', 'ext': '.wiki',
                       \ 'nested_syntaxes': {'python': 'python', 'c++': 'cpp', 'js':'javascript', 'html':'html'}}]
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

" === vim-arduino ==="
" my_file.ino [arduino:avr:uno]
function! ArduinoStatusLine()
  let port = arduino#GetPort()
  let line = '[' . g:arduino_board . '] [' . g:arduino_programmer . ']'
  if !empty(port)
    let line = line . ' (' . port . ':' . g:arduino_serial_baud . ')'
  endif
  return line
endfunction

augroup ArduinoStatusLine
  autocmd! * <buffer>
  autocmd BufWinEnter <buffer> setlocal stl=%f\ %h%w%m%r\ %{ArduinoStatusLine()}\ %=\ %(%l,%c%V\ %=\ %P%)
augroup END

autocmd BufNewFile,BufRead *.ino let g:airline_section_x='%{ArduinoStatusLine()}'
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
 " colorscheme OceanicNext
  colorscheme Andromeda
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

" coc.nvim color changes
hi! link CocErrorSign WarningMsg
hi! link CocWarningSign Number
hi! link CocInfoSign Type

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

" === CHADtree shorcuts === "
nnoremap <C-b> <cmd>CHADopen<cr>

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
let g:markdown_fenced_languages = ['html',  'css', 'javascript', 'js=javascript', 'json=javascript', 'sql', 'python', 'r', 'bash', 'ruby', 'sass', 'xml']
let g:markdown_syntax_conceal = 0

" Python
autocmd BufRead,BufNewFile *.py let python_highlight_all=1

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
