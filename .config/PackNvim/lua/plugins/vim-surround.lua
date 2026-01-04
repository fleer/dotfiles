--[[
  Surround.vim is all about 'surroundings': parentheses, brackets, quotes, XML tags, and more.
  The plugin provides mappings to easily delete, change and add such surroundings in pairs.
  It's easiest to explain with examples. Press cs"' inside
   Hello world!"
  to change it to
   'Hello world!'
  Now press cs'<q> to change it to
   <q>Hello world!</q>
  ]]
--
vim.pack.add({ "https://github.com/tpope/vim-surround" }, { confirm = false })
