return {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",

    config = function(_, opts)
        vim.api.nvim_set_hl(0, "IblScope", { fg = "#A0A0A0" })
        vim.api.nvim_set_hl(0, "IblIndent", { fg = "#454545" })

        require("ibl").setup({
            enabled = true,
            indent = {
                char = "┆",
                -- char = "│",
                -- char = "╎",
            },
            scope = {
                enabled = false,
            },
        })
    end,
}
