-- set <leader> variable
vim.g.mapleader = ' '

vim.opt.wrap = false          -- turn off line wrapping
vim.opt.ruler = false         -- turn off ruler
vim.opt.number = true         -- turn on line numbers
vim.opt.relativenumber = true --
vim.opt.scrolloff = 5         -- start scrolling before the cursor reaches the edge of the window
vim.opt.sidescrolloff = 3
vim.opt.cursorline = true     -- highlight current line

-- set std indentation
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.smartindent = true
vim.opt.autoindent = true

vim.opt.fileformat = 'unix' -- ('\n' instead of '\r\n')

-- netrw visuals & interface
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 0
-- vim.g.netrw_browse_split = 2

-- show whitespace
vim.opt.list = true
vim.opt.listchars = {
	space = '·',
	nbsp = '␣',
	trail = '•',
	tab = '  🭵', -- '▸ ', '» ', '  ┃'
	extends = '🡆',
	precedes = '🡄',
	eol = '↩', -- '↲', '↩'
}

-- ###############################################
-- keybinds
-- ###############################################

-- navigation
vim.keymap.set('n', '<C-d>', '<C-d>zz', { noremap = true, silent = true, desc = 'Halft page down (centered)' })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { noremap = true, silent = true, desc = 'Halft page down (centered)' })

-- move lines up/down
vim.keymap.set('n', '<M-j>', ':m .+1<CR>==', { desc = 'Move line down' })
vim.keymap.set('n', '<M-k>', ':m .-2<CR>==', { desc = 'Move line up' })
vim.keymap.set('v', '<M-j>', ":m '>+1<CR>gv=gv", { desc = 'Move selection down' })
vim.keymap.set('v', '<M-k>', ":m '<-2<CR>gv=gv", { desc = 'Move selection up' })

-- Terminal mode keybinds
vim.keymap.set('t', '<M-Esc>', [[<C-\><C-n>]], { noremap = true, silent = true, desc = 'Exit terminal mode' })
-- vim.keymap.set('t', '<M-C-W>h', [[<C-\><C-n><C-w>h]], { noremap = true, silent = true, desc = 'Exit terminal mode and go to left window' })
-- vim.keymap.set('t', '<M-C-W>j', [[<C-\><C-n><C-w>j]], { noremap = true, silent = true, desc = 'Exit terminal mode and go to window below' })
-- vim.keymap.set('t', '<M-C-W>k', [[<C-\><C-n><C-w>k]], { noremap = true, silent = true, desc = 'Exit terminal mode and go to window above' })
-- vim.keymap.set('t', '<M-C-W>l', [[<C-\><C-n><C-w>l]], { noremap = true, silent = true, desc = 'Exit terminal mode and go to right window' })

-- Tab related keybinds
vim.keymap.set('n', '<leader>tn', 'gt', { noremap = true, silent = true, desc = 'Next tab' })
vim.keymap.set('n', '<leader>tp', 'gT', { noremap = true, silent = true, desc = 'Previous tab' })
vim.keymap.set('n', '<leader>tc', ':tabclose<CR>', { noremap = true, silent = true, desc = 'Close current tab' })

-- Go to tab x (1-9 and 0)
for i = 1, 9 do
	vim.keymap.set('n', '<leader>t' .. i, function()
		vim.cmd('tabn ' .. i) -- jump to tab number i
	end, { noremap = true, silent = true, desc = 'Go to tab ' .. i })
end

-- Buffer keybinds
vim.keymap.set('n', '<leader>bb', ':enew<CR>', { noremap = true, silent = true, desc = 'New buffer' })
vim.keymap.set('n', '<leader>bn', ':bn<CR>', { noremap = true, silent = true, desc = 'Next buffer' })
vim.keymap.set('n', '<leader>bp', ':bp<CR>', { noremap = true, silent = true, desc = 'Previous buffer' })
vim.keymap.set('n', '<leader>bc', ':bdelete<CR>', { noremap = true, silent = true, desc = 'Discard current buffer' })
