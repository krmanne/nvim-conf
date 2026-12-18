return {
	"lukas-reineke/indent-blankline.nvim",
	main = "ibl",
	event = { "BufReadPost", "BufNewFile" },

	config = function()
		-- Highlight groups
		vim.api.nvim_set_hl(0, "IblIndent", {
			fg = "#454545",
		})

		vim.api.nvim_set_hl(0, "IblScope", {
			fg = "#A0A0A0",
		})

		require("ibl").setup({
			enabled = true,

			indent = {
				-- char = "┆",
				char = "│",
				-- char = "╎",
				highlight = "IblIndent",
			},

			scope = {
				enabled = true,
				show_start = false,
				show_end = false,
				char = "│",
				highlight = "IblScope",
			},

			exclude = {
				filetypes = {
					"help",
					"dashboard",
					"lazy",
					"mason",
					"notify",
					"NvimTree",
				},
			},
		})
	end,
}
