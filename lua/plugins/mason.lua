-- mason.nvim has to be set up before mason-lspconfig.nvim
require('mason').setup()

require('mason-lspconfig').setup({
	ensure_installed = { 'lua_ls', 'codebook', 'clangd' },
})
