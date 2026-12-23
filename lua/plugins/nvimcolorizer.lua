vim.filetype.add({
	extension = {
		theme = "theme",
	},
})

return {
	{
		"NvChad/nvim-colorizer.lua",
		ft = {
			"markdown",
			"html",
			"css",
			"scss",
			"javascript",
			"typescript",
			"lua",
			"theme",
		},
		opts = {
			user_default_options = {
				names = false,
				rgb_fn = true,
				hsl_fn = false,
				RRGGBB = true,
				RRGGBBAA = true,
				mode = "background",
			},
		},
	},
}
