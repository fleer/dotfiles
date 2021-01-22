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

" === Editing Plugins === "

"indent guides
"Plug 'thaerkh/vim-indentguides'
Plug 'Yggdroot/indentLine'

" auto-end certain structures
Plug 'tpope/vim-endwise'

" auto-close plugin --> replaced by coc-pairs
" Plug 'rstacruz/vim-closer'

" Commenting
"Use gcc to comment out a line (takes a count),
"gc to comment out the target of a motion (for example,
"gcap to comment out a paragraph), gc in visual mode to comment out the selection,
"and gc in operator pending mode to target a comment.
Plug 'tpope/vim-commentary'

" Plugin for Undo-Tree
" Plug 'sjl/gundo.vim'
Plug 'mbbill/undotree'

" store and restore the last folds by `:mkview` and `:loadview`.
Plug 'kopischke/vim-stay'

" Intellisense Engine
Plug 'neoclide/coc.nvim', {'branch': 'release'}

" Denite - Fuzzy finding, buffer management
" Plug 'Shougo/denite.nvim'

" fzf
Plug 'junegunn/fzf', { 'dir': '~/.fzf', 'do': './install --all' }
Plug 'junegunn/fzf.vim'

" Snippet support
Plug 'Shougo/neosnippet'
Plug 'Shougo/neosnippet-snippets'

" Print function signatures in echo area
Plug 'Shougo/echodoc.vim'

"Select a part of your code and open it in a new buffer! When you’re ready to go back to the original file, just save it and your isolated changes appear instantly!
Plug 'chrisbra/NrrwRgn'
"<Leader>nr - Open the current visual selection in a new narrowed window

"Surround.vim is all about 'surroundings': parentheses, brackets, quotes, XML tags, and more.
"The plugin provides mappings to easily delete, change and add such surroundings in pairs.
"It's easiest to explain with examples. Press cs"' inside
" Hello world!"
"to change it to
" 'Hello world!'
" Now press cs'<q> to change it to
" <q>Hello world!</q>
"Plug 'tpope/vim-surround'
"
"vim-sandwich is a set of operator and textobject plugins to add/delete/replace surroundings of a sandwiched textobject, like (foo), 'bar'.
Plug 'machakann/vim-sandwich'
" Add
"Press sa{motion/textobject}{addition}. For example, a key sequence saiw( makes foo to (foo).
"
"Delete
"Press sdb or sd{deletion}. For example, key sequences sdb or sd( makes (foo) to foo. sdb searches a set of surrounding automatically.
"
"Replace
"Press srb{addition} or sr{deletion}{addition}. For example, key sequences srb" or sr(" makes (foo) to "foo".

" Vim plugin that provides additional text objects
" To change the text in the next pair of parentheses, use the cin) command
Plug 'wellle/targets.vim'

" === Javascript Plugins === "

"html & javascrip
Plug 'pangloss/vim-javascript'
" syntax highlighting for html literals as in lit-element and poymer3
" requires pangloss/vim-javascript
Plug 'jonsmithers/vim-html-template-literals'
"
" Improved syntax highlighting and indentation
" Plug 'othree/yajs.vim'
" Syntax highlighting for javascript libraries
" Plug 'othree/javascript-libraries-syntax.vim'


" Generad JSDoc commands based on function signature
"Plug 'heavenshell/vim-jsdoc'

" === LaTeX Plugins === "
Plug 'lervag/vimtex'

" === Git Plugins === "
Plug 'tpope/vim-fugitive'

"NERD-Tree-git-plugin
Plug 'Xuyuanp/nerdtree-git-plugin'

" Enable git changes to be shown in sign column
Plug 'mhinz/vim-signify'

" === vimwiki === "
Plug 'vimwiki/vimwiki'
"vim-taskwarrior
Plug 'tbabej/taskwiki'
Plug 'farseer90718/vim-taskwarrior'

" calendar plugin
Plug 'mattn/calendar-vim'

" === Tagbar ===
Plug 'majutsushi/tagbar'

" === FuzzyFinder ===
"Plug 'vim-scripts/L9'
"Plug 'vim-scripts/FuzzyFinder'

" === Improved AnsiEsc.vim ===
Plug 'powerman/vim-plugin-AnsiEsc'

" === orgMode === "
"Plug 'jceb/vim-orgmode'

" === Syntax Highlighting === "
"
" Python syntax highlighting
Plug 'numirias/semshi', {'do': ':UpdateRemotePlugins'}
"
" Typescript syntax highlighting
Plug 'HerringtonDarkholme/yats.vim'

" Syntax highlighting for html
Plug 'othree/html5.vim'

" This plugin causes trailing whitespace to be highlighted in red.
"Plug 'bronson/vim-trailing-whitespace'
Plug 'ntpeters/vim-better-whitespace'

"Markdown
Plug 'tpope/vim-markdown'

" Cpp
Plug 'bfrg/vim-cpp-modern'

" === UI === "
" Start Page
Plug 'mhinz/vim-startify'

" Multi Cursor
Plug 'mg979/vim-visual-multi'

" File explorer
"Plug 'scrooloose/nerdtree'
" CHADTree requeires Python 3.8.2
Plug 'ms-jpq/chadtree', {'branch': 'chad', 'do': 'python3 -m chadtree deps'}

" Customized vim status line
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'

" Colorscheme
Plug 'mhartington/oceanic-next'
Plug 'NLKNguyen/papercolor-theme'
Plug 'haishanh/night-owl.vim'
Plug 'morhetz/gruvbox'

"An always-on highlight for a unique character in every word on a line to help you use f, F and family.
Plug 'unblevable/quick-scope'

" Icons
Plug 'tiagofumo/vim-nerdtree-syntax-highlight'
Plug 'ryanoasis/vim-devicons'

" Quick navigation through quickfix list
Plug 'tpope/vim-unimpaired'


" Initialize plugin system
call plug#end()
