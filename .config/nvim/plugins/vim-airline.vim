Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'

" Don't dispay mode in command line (airilne already shows it)
set noshowmode

" Disable line/column number in status line
" Shows up in preview window when airline is disabled if not
set noruler

" Wrap in try/catch to avoid errors on initial install before plugin is available
try

" === Vim airline ==== "

" let g:airline_theme = 'dracula'
" let g:airline_theme = 'night_owl'
let g:airline_theme = 'base16_monokai'

let g:airline_left_sep = ''
let g:airline_right_sep = ''

let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#left_sep = ' '
let g:airline#extensions#tabline#left_alt_sep = ' '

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
let g:airline#extensions#hunks#enabled=1

catch
  echo 'Airline not installed. It should work after running :PlugInstall'
endtry

