-- Convenience commands around vim.pack

vim.api.nvim_create_user_command('PackUpdate', function()
	vim.pack.update()
end, { desc = 'Update plugins (:write to confirm, :quit to discard)' })

vim.api.nvim_create_user_command('PackRestore', function()
	vim.pack.update(nil, { target = 'lockfile' })
end, { desc = 'Restore plugins to the revisions in the lockfile' })

vim.api.nvim_create_user_command('PackClean', function()
	local unused = vim.iter(vim.pack.get(nil, { info = false }))
		:filter(function(plugin)
			return not plugin.active
		end)
		:map(function(plugin)
			return plugin.spec.name
		end)
		:totable()

	if #unused == 0 then
		vim.notify('No unused plugins')
		return
	end

	local message = 'Delete these unused plugins?\n\n' .. table.concat(unused, '\n')
	if vim.fn.confirm(message, '&Yes\n&No', 2) == 1 then
		vim.pack.del(unused)
	end
end, { desc = 'Delete installed plugins that are no longer used' })
