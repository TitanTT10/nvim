return {
	settings = {
		['rust-analyzer'] = {
			inlayHints = {
				-- Customize specific types of hints
				parameterHints = { enable = true },
				typeHints = { enable = true },
				chainingHints = { enable = true },
				lifetimeElisionHints = { enable = 'always', useParameterNames = true },
			},
			-- Additional Rust analyzer configurations can go here
			diagnostics = {
				enable = true,
				experimental = { enable = true },
			},
		},
	},
}
