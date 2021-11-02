Plug 'vim-test/vim-test'

" these "Ctrl mappings" work well when Caps Lock is mapped to Ctrl
nmap <leader> tn :TestNearest<CR>
nmap <leader> tf :TestFile<CR>
nmap <leader> ts :TestSuite<CR>
nmap <leader> tl :TestLast<CR>
nmap <leader> tg :TestVisit<CR>

" Where to show results
let test#strategy = "neovim"

" Where to open terminal
let test#neovim#term_position = "topleft"

let test#python#runner = 'pytest'
" Runners available are 'pytest', 'nose', 'nose2', 'djangotest', 'djangonose', 'mamba', and Python's built-in unittest as 'pyunit'
