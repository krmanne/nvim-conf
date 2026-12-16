return {
    {
        "vague2k/vague.nvim",
        name = "vague",
        lazy = false,
        priority = 1000,

        opts = {
            transparent = true,
            italic = false,

            on_highlights = function(hl, c)
                local statusline_bg = c.inactiveBg

                -- Statusline
                hl.StatusLine = { bg = statusline_bg, fg = c.fg }
                hl.StatusLineMode = { bg = statusline_bg, fg = c.plus, bold = true }
                hl.StatusLinePath = { bg = statusline_bg, fg = c.fg }
                hl.StatusLineBranch = { bg = statusline_bg, fg = c.plus }
                hl.StatusLineError = { bg = statusline_bg, fg = c.error }
                hl.StatusLineWarn = { bg = statusline_bg, fg = c.warning }
                hl.StatusLineHint = { bg = statusline_bg, fg = c.hint }
                hl.StatusLineLines = { bg = statusline_bg, fg = c.comment }
                hl.StatusLineFileSize = { bg = statusline_bg, fg = c.comment }
                hl.StatusLineCur = { bg = statusline_bg, fg = c.plus, bold = true }

                -- Transparency
                hl.Normal = { bg = "none" }
                hl.NormalNC = { bg = "none" }
                hl.SignColumn = { bg = "none" }
                hl.FoldColumn = { bg = "none" }
                hl.LineNr = { bg = "none" }
                hl.EndOfBuffer = { bg = "none" }
                hl.ColorColumn = { bg = statusline_bg }
                hl.CursorLine = { bg = "none" }
                hl.CursorColumn = { bg = "none" }

                -- Comments
                hl.Comment = { fg = c.comment, italic = false }
                hl["@comment"] = { fg = c.comment, italic = false }
                hl["@comment.documentation"] = { fg = c.comment, italic = false }

                -- Diagnostics
                hl.DiagnosticUnderlineError = {
                    underline = true,
                    undercurl = false,
                    sp = c.error,
                }
                hl.DiagnosticUnderlineWarn = {
                    underline = true,
                    undercurl = false,
                    sp = c.warning,
                }
                hl.DiagnosticUnderlineInfo = {
                    underline = true,
                    undercurl = false,
                    sp = c.hint,
                }
                hl.DiagnosticUnderlineHint = {
                    underline = true,
                    undercurl = false,
                    sp = c.hint,
                }

                -- Disable italics globally
                for _, group in pairs(hl) do
                    if type(group) == "table" then
                        group.italic = false
                    end
                end

                -- Comments remain non-italic
                hl.Comment.italic = false
                hl["@comment"].italic = false
                hl["@comment.documentation"].italic = false

                -- indent-blankline.nvim
                hl.IblIndent = { fg = c.comment }
                hl.IblScope = { fg = c.plus }
                hl.IblWhitespace = { fg = c.comment }
            end,
        },

        config = function(_, opts)
            vim.o.background = "dark"
            require("vague").setup(opts)
            vim.cmd.colorscheme("vague")
        end,
    },
}
