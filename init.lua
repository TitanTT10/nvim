-- cache compiled Lua modules for faster startup
vim.loader.enable()

require('vim-options') -- first: sets <leader> before any mapping is defined
require('plugins')
require('lsp-options')
require('tree-sitter')
require('usercommands')
require('pack-commands')

