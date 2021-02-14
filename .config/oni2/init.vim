nmap \ <Leader>
" === Search shorcuts === "
"   <leader>h - Find and replace
"   <leader>/ - Claer highlighted search terms while preserving history
map <leader>h :%s###<left><left>
nmap <silent> <leader>/ :nohlsearch<CR>

" === Inser one single character in normal mode ===
nnoremap <C-i> :exec "normal i".nr2char(getchar())."\e"<CR>
nnoremap <C-s> :exec "normal a".nr2char(getchar())."\e"<CR>
