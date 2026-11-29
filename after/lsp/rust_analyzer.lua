return {
	settings = {
		['rust-analyzer'] = {
			inlayHints = {
				parameterHints = { enable = true },
				typeHints = { enable = true },
				chainingHints = { enable = true },
				lifetimeElisionHints = { enable = 'always', useParameterNames = true },
			},
			diagnostics = {
				enable = true,
				experimental = { enable = true },
			},
		},
	},
}
