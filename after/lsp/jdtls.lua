local java_settings = {
	java = {
		import = {
			generatesMetadataFilesAtProjectRoot = false,
			gradle = { enabled = true },
		},
		imports = {
			gradle = {
				wrapper = {
					checksums = {
						{
							sha256 = '621008afc4f5d59357fcf06ffa644dd5aade5e091bdc363742710445f73cdaf8',
							allowed = true,
						},
					},
				},
			},
		},
	},
}

return {
	cmd_env = {
		JAVA_TOOL_OPTIONS = '-Djava.import.generatesMetadataFilesAtProjectRoot=false',
	},
	settings = java_settings,
	init_options = {
		settings = java_settings,
	},
}
