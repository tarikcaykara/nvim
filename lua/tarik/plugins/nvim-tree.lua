return {
	"nvim-tree/nvim-tree.lua",

	lazy = false,

	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},

	opts = {
		renderer = {
			icons = {
				glyphs = {
					folder = {
						arrow_closed = "",
						arrow_open = "",
					},
				},
			},
		},
		actions = {
			open_file = {
				window_picker = {
					enable = false,
				},
			},
		},
	},

	config = function(_, opts)
		require("nvim-tree").setup(opts)

		local function set_highlights()
			vim.api.nvim_set_hl(0, "NvimTreeIndentMarker", {
				fg = "#3FC5FF",
			})
		end

		set_highlights()

		vim.api.nvim_create_autocmd("ColorScheme", {
			group = vim.api.nvim_create_augroup("NvimTreeHighlights", {
				clear = true,
			}),
			callback = set_highlights,
		})
	end,
	keys = {
		{
			"<leader>e",
			"<cmd>NvimTreeToggle<CR>",
			desc = "Toggle file explorer",
		},
	},
}
