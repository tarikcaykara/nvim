return {
    {
        "christoomey/vim-tmux-navigator",
    },
    {
        "szw/vim-maximizer",

        cmd = "MaximizerToggle",

        keys = {
            {
                "<leader>sm",
                "<cmd>MaximizerToggle<CR>",
                desc = "Toggle window maximization",
            },
        },
    },
}
