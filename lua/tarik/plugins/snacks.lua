return {
    "folke/snacks.nvim",

    opts = {},

    keys = {
        {
            "<leader>rf",
            function()
                require("snacks").rename.rename_file()
            end,
            desc = "Rename current file",
        },
    },
}
