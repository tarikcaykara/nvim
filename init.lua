-- Leader keys
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Disable netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Core configuration
require("tarik.core.options")

-- Plugin manager
require("tarik.config.lazy")

-- General keymaps
require("tarik.core.keymaps")
