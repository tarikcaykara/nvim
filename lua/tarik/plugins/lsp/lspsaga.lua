return {
    "nvimdev/lspsaga.nvim",
    branch = "main",

    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },

    opts = {
        scroll_preview = {
            scroll_up = "<C-k>",
            scroll_down = "<C-j>",
        },

        finder = {
            keys = {
                toggle_or_open = "<CR>",
            },
        },

        definition = {
            keys = {
                edit = "<CR>",
            },
        },
    },
}
