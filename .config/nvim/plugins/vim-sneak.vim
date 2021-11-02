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

