" === vimwiki === "
Plug 'vimwiki/vimwiki'

" Only files in vimwiki folder are seen as vimwiki
" let g:vimwiki_ext2syntax = {}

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
" Ignore markdown files
let g:vimwiki_global_ext = 0
