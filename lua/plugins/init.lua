
local function gh(repo)
	return 'https://github.com/' .. repo
end

-- ### build steps ###
local function build_fzf_native(path)
	vim.notify('Building telescope-fzf-native.nvim ...')
	local ok, result = pcall(function()
		return vim.system({ 'make' }, { cwd = path, text = true }):wait()
	end)
	if not ok or result.code ~= 0 then
		local reason = ok and result.stderr or tostring(result)
		vim.notify('Building telescope-fzf-native.nvim failed:\n' .. reason, vim.log.levels.ERROR)
	end
end

-- Must be registered before the first `vim.pack` call, otherwise it misses
-- the initial installation.
vim.api.nvim_create_autocmd('PackChanged', {
	group = vim.api.nvim_create_augroup('config-pack-build', { clear = true }),
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == 'telescope-fzf-native.nvim' and (kind == 'install' or kind == 'update') then
			build_fzf_native(ev.data.path)
		end
	end,
})

-- ### plugins ###
local added, add_error = pcall(vim.pack.add, {
	-- colorscheme
	{ src = gh('rose-pine/neovim'), name = 'rose-pine' },

	{ src = gh('saghen/blink.cmp'), version = vim.version.range('1.*') },
	gh('rafamadriz/friendly-snippets'), -- dependency of blink.cmp

	-- LSP servers
	gh('neovim/nvim-lspconfig'),
	gh('mason-org/mason.nvim'),
	gh('mason-org/mason-lspconfig.nvim'),

	-- fuzzy finder
	{ src = gh('nvim-telescope/telescope.nvim'), version = 'stable' },
	gh('nvim-telescope/telescope-fzf-native.nvim'), -- needs `make`
	gh('nvim-telescope/telescope-ui-select.nvim'),
	gh('nvim-lua/plenary.nvim'),                 -- used by telescope and lazygit

	-- code folding
	gh('kevinhwang91/nvim-ufo'),
	gh('kevinhwang91/promise-async'), -- used by nvim-ufo

	-- UI
	gh('goolord/alpha-nvim'),
	gh('nvim-tree/nvim-web-devicons'), -- used by alpha and lualine
	gh('nvim-lualine/lualine.nvim'),
	gh('brenoprata10/nvim-highlight-colors'),

	-- git
	gh('kdheepak/lazygit.nvim'),
})

if not added then
	vim.notify(tostring(add_error), vim.log.levels.ERROR)
end

local found, fzf_native = pcall(vim.pack.get, { 'telescope-fzf-native.nvim' }, { info = false })
if found and not vim.uv.fs_stat(fzf_native[1].path .. '/build/libfzf.so') then
	build_fzf_native(fzf_native[1].path)
end

-- ### plugin setup ###
local modules = {
	'colorscheme', -- first, so that later plugins see its highlight groups
	'autocomplete',
	'mason',
	'telescope',
	'code-folding',
	'greeter',
	'lualine',
	'highlight-colors',
	'lazygit',
}

for _, module in ipairs(modules) do
	local ok, err = pcall(require, 'plugins.' .. module)
	if not ok then
		vim.notify(('Failed to set up `plugins.%s`:\n%s'):format(module, err), vim.log.levels.ERROR)
	end
end
