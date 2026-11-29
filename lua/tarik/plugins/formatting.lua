return {
    "stevearc/conform.nvim",

    cmd = { "ConformInfo" },

    opts = {
        formatters_by_ft = {
            lua = { "stylua" },

            javascript = { "biome", "prettier", stop_after_first = true, lsp_format = "never" },
            javascriptreact = { "biome", "prettier", stop_after_first = true, lsp_format = "never" },
            typescript = { "biome", "prettier", stop_after_first = true, lsp_format = "never" },
            typescriptreact = { "biome", "prettier", stop_after_first = true, lsp_format = "never" },
            json = { "biome", "prettier", stop_after_first = true, lsp_format = "never" },
            jsonc = { "biome", "prettier", stop_after_first = true, lsp_format = "never" },
            css = { "biome", "prettier", stop_after_first = true, lsp_format = "never" },
        },

        formatters = {
            biome = {
                require_cwd = true,
            },
            prettier = {
                require_cwd = true,
            },
        },

        default_format_opts = {
            lsp_format = "fallback",
        },
    },

    keys = {
        {
            "<leader>fm",
            function()
                require("conform").format({ async = true })
            end,
            desc = "Format file",
        },
    },
}
