-- Language-specific indentation settings

local indent_config = {
	-- Spaces
	javascript = { width = 2, expandtab = true },
	typescript = { width = 2, expandtab = true },
	javascriptreact = { width = 2, expandtab = true },
	typescriptreact = { width = 2, expandtab = true },
	html = { width = 2, expandtab = true },
	css = { width = 2, expandtab = true },
	json = { width = 2, expandtab = true },
	yaml = { width = 2, expandtab = true },
	python = { width = 4, expandtab = true },
	c = { width = 2, expandtab = true },
	cpp = { width = 2, expandtab = true },
	rust = { width = 4, expandtab = true },

	-- Tabs
	go = { width = 4, expandtab = false },
	lua = { width = 2, expandtab = false },
	make = { width = 4, expandtab = false },
}

-- Apply indentation settings based on filetype
vim.api.nvim_create_autocmd("FileType", {
	pattern = "*",
	callback = function()
		local config = indent_config[vim.bo.filetype]

		if not config then
			return
		end

		vim.opt_local.tabstop = config.width
		vim.opt_local.shiftwidth = config.width
		vim.opt_local.softtabstop = config.width
		vim.opt_local.expandtab = config.expandtab
	end,
})
