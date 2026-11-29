return {
    "mason-org/mason-lspconfig.nvim",

    dependencies = {
        {
            "mason-org/mason.nvim",
            opts = {},
        },
        "neovim/nvim-lspconfig",
        "nvimdev/lspsaga.nvim",
    },

    opts = {
        ensure_installed = {
            "tsc",
            "html",
            "cssls",
            "tailwindcss",
            "lua_ls",
            "biome",
        },

        automatic_enable = true,
    },
}
