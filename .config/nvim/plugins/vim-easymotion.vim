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

Plug 'easymotion/vim-easymotion'
