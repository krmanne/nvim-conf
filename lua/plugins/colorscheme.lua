return {
	{
		"EdenEast/nightfox.nvim",
		name = "nightfox",
		lazy = false,
		priority = 1000,

		opts = {
			options = {
				transparent = true,
				styles = {
					comments = "NONE",
					keywords = "NONE",
					functions = "NONE",
					variables = "NONE",
				},
			},
		},

		config = function(_, opts)
			vim.o.background = "dark"
			require("nightfox").setup(opts)
			vim.cmd.colorscheme("carbonfox")

			local c = require("nightfox.palette").load("carbonfox")
			local hl = vim.api.nvim_set_hl

			-- Statusline
			local statusline_bg = c.bg1

			hl(0, "StatusLine", { bg = statusline_bg, fg = c.fg1 })
			hl(0, "StatusLineMode", { bg = statusline_bg, fg = c.cyan.base, bold = true })
			hl(0, "StatusLinePath", { bg = statusline_bg, fg = c.fg1 })
			hl(0, "StatusLineBranch", { bg = statusline_bg, fg = c.green.base })
			hl(0, "StatusLineError", { bg = statusline_bg, fg = c.red.base })
			hl(0, "StatusLineWarn", { bg = statusline_bg, fg = c.yellow.base })
			hl(0, "StatusLineHint", { bg = statusline_bg, fg = c.magenta.base })
			hl(0, "StatusLineLines", { bg = statusline_bg, fg = c.comment })
			hl(0, "StatusLineFileSize", { bg = statusline_bg, fg = c.comment })
			hl(0, "StatusLineCur", { bg = statusline_bg, fg = c.orange.base, bold = true })

			-- Transparency
			hl(0, "Normal", { bg = "NONE" })
			hl(0, "NormalNC", { bg = "NONE" })
			hl(0, "SignColumn", { bg = "NONE" })
			hl(0, "FoldColumn", { bg = "NONE" })
			hl(0, "LineNr", { bg = "NONE" })
			hl(0, "EndOfBuffer", { bg = "NONE" })
			hl(0, "ColorColumn", { bg = c.bg1 })
			hl(0, "CursorLine", { bg = "NONE" })
			hl(0, "CursorColumn", { bg = "NONE" })

			-- Comments
			hl(0, "Comment", { fg = c.comment, italic = false })
			hl(0, "@comment", { fg = c.comment, italic = false })
			hl(0, "@comment.documentation", { fg = c.comment, italic = false })

			-- Diagnostics
			hl(0, "DiagnosticUnderlineError", {
				underline = true,
				undercurl = false,
				sp = c.red.base,
			})
			hl(0, "DiagnosticUnderlineWarn", {
				underline = true,
				undercurl = false,
				sp = c.yellow.base,
			})
			hl(0, "DiagnosticUnderlineInfo", {
				underline = true,
				undercurl = false,
				sp = c.cyan.base,
			})
			hl(0, "DiagnosticUnderlineHint", {
				underline = true,
				undercurl = false,
				sp = c.magenta.base,
			})

			-- indent-blankline.nvim
			hl(0, "IblIndent", { fg = c.bg3 })
			hl(0, "IblScope", { fg = c.cyan.base })
			hl(0, "IblWhitespace", { fg = c.bg3 })
		end,
	},
}
