local telescope = require('telescope')
local builtin = require('telescope.builtin')

-- set keybinds
vim.keymap.set('n', '<leader>?', builtin.keymaps, { desc = 'Telescope list normal mode keymappings' })
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fs', builtin.lsp_document_symbols, { desc = 'Telescope LSP document symbols' })
vim.keymap.set('n', '<leader>fm', builtin.marks, { desc = 'Telescope list marks' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>man', builtin.man_pages, { desc = 'Telescope system manpages' })
vim.keymap.set('n', '<leader>opt', builtin.vim_options, { desc = 'Telescope list and edit vim options' })

-- diagnostics keybinds
vim.keymap.set('n', '<leader>dd', builtin.diagnostics,
	{ noremap = true, silent = true, desc = 'Telescope diagnostics' })
-- Alternative without Telescope: vim.keymap.set('n', '<leader>dd', vim.diagnostic.setloclist, { desc = 'Set location list' })

telescope.setup({
	defaults = require('telescope.themes').get_ivy {},
})

-- To get extensions loaded and working with telescope, you need to call
-- load_extension, somewhere after setup function.
-- ui-select goes first, so that it still works if the fzf library is broken.
telescope.load_extension('ui-select')
telescope.load_extension('fzf')
