return {
	"neovim/nvim-lspconfig",

	dependencies = {
		"hrsh7th/cmp-nvim-lsp",
	},

	config = function()
		-- Shared LSP capabilities
		local capabilities = require("cmp_nvim_lsp").default_capabilities()

		capabilities.workspace = capabilities.workspace or {}
		capabilities.workspace.fileOperations = {
			willRename = true,
			didRename = true,
		}

		vim.lsp.config("*", {
			capabilities = capabilities,
		})

		-- Buffer-local LSP keymaps
		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("UserLspConfig", {
				clear = true,
			}),

			callback = function(event)
				local function map(lhs, rhs, desc)
					vim.keymap.set("n", lhs, rhs, {
						buffer = event.buf,
						silent = true,
						desc = desc,
					})
				end

				map("gf", "<cmd>Lspsaga finder<CR>", "Find references")
				map("gD", vim.lsp.buf.declaration, "Go to declaration")
				map("gd", "<cmd>Lspsaga peek_definition<CR>", "Peek definition")
				map("gi", vim.lsp.buf.implementation, "Go to implementation")

				map("<leader>ca", "<cmd>Lspsaga code_action<CR>", "Code action")
				map("<leader>rn", "<cmd>Lspsaga rename<CR>", "Rename symbol")
				map("<leader>D", "<cmd>Lspsaga show_line_diagnostics<CR>", "Line diagnostics")
				map("<leader>d", "<cmd>Lspsaga show_cursor_diagnostics<CR>", "Cursor diagnostics")

				map("[d", "<cmd>Lspsaga diagnostic_jump_prev<CR>", "Previous diagnostic")
				map("]d", "<cmd>Lspsaga diagnostic_jump_next<CR>", "Next diagnostic")

				map("K", "<cmd>Lspsaga hover_doc<CR>", "Hover documentation")
				map("<leader>o", "<cmd>Lspsaga outline<CR>", "Symbol outline")
			end,
		})

		-- Lua language server
		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					diagnostics = {
						globals = { "vim" },
					},
					workspace = {
						library = {
							vim.fn.expand("$VIMRUNTIME/lua"),
							vim.fn.stdpath("config") .. "/lua",
						},
					},
				},
			},
		})
	end,
}
