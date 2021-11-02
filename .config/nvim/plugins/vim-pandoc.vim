" ============================================================================ "
" ===                                 Pandoc.                              === "
" ============================================================================ "
Plug 'vim-pandoc/vim-pandoc'
Plug 'vim-pandoc/vim-pandoc-syntax'

let g:pandoc#filetypes#handled = ["pandoc", "markdown"]
let g:pandoc#filetypes#pandoc_markdown = 0

" Command for creating reveal.js slides
" If you want your lists to display incrementally (one item at a time), use the -i option."
" With all HTML slide formats, the --self-contained option can be used to produce a single file that contains all of the data necessary to display the slide show, including linked scripts, stylesheets, images, and videos.

:command CreateSlides Pandoc revealjs -s --mathjax -V theme=white -V revealjs-url=https://unpkg.com/reveal.js@3.9.2/
:command CreateSlidesProd Pandoc revealjs -s --mathjax --self-contained -V theme=white -V revealjs-url=https://unpkg.com/reveal.js@3.9.2/
":command CreateSlides Pandoc slidy -s --mathjax
