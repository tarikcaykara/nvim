return {
	"nvim-telescope/telescope.nvim",
	version = "*",

	cmd = "Telescope",

	dependencies = {
		"nvim-lua/plenary.nvim",
		{
			"nvim-telescope/telescope-fzf-native.nvim",
			build = "make",
		},
	},

	keys = {
		{ "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files" },
		{ "<leader>fs", "<cmd>Telescope live_grep<CR>", desc = "Search text" },
		{ "<leader>fc", "<cmd>Telescope grep_string<CR>", desc = "Search word" },
		{ "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Find buffers" },
		{ "<leader>fh", "<cmd>Telescope help_tags<CR>", desc = "Find help" },
	},

	config = function()
		local telescope = require("telescope")
		local actions = require("telescope.actions")

		telescope.setup({
			defaults = {
				mappings = {
					i = {
						["<C-k>"] = actions.move_selection_previous,
						["<C-j>"] = actions.move_selection_next,
						["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
					},
				},
			},
		})

		local ok, err = pcall(telescope.load_extension, "fzf")

		if not ok then
			vim.notify("Failed to load Telescope FZF: " .. tostring(err), vim.log.levels.WARN)
		end
	end,
}
