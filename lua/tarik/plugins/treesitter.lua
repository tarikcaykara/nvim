return {
    "nvim-treesitter/nvim-treesitter",

    branch = "main",
    lazy = false,
    build = ":TSUpdate",

    config = function()
        require("nvim-treesitter").install({
            "lua",
            "vim",
            "vimdoc",
            "javascript",
            "typescript",
            "tsx",
            "html",
            "css",
            "json",
            "yaml",
            "toml",
            "markdown",
            "markdown_inline",
            "bash",
            "dockerfile",
            "sql",
        })

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("UserTreesitter", {
                clear = true,
            }),

            pattern = {
                "lua",
                "vim",
                "help",
                "javascript",
                "javascriptreact",
                "typescript",
                "typescriptreact",
                "html",
                "css",
                "json",
                "jsonc",
                "yaml",
                "toml",
                "markdown",
                "sh",
                "dockerfile",
                "sql",
            },

            callback = function(event)
                pcall(vim.treesitter.start, event.buf)
            end,
        })
    end,
}
