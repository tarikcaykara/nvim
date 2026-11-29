# Neovim Configuration

My personal Neovim configuration focused on simplicity,
modularity, maintainability, and project-specific development tooling.

## Features

- Plugin management with lazy.nvim
- Modular plugin specifications with automatic imports
- Native Neovim LSP configuration
- Language server management with Mason
- Autocompletion and snippets with nvim-cmp and LuaSnip
- Project-specific formatting with Conform.nvim
- Linting with Biome
- Syntax highlighting with Tree-sitter
- Fuzzy finding with Telescope and FZF
- File exploration with NvimTree
- LSP-aware file renaming with Snacks.nvim
- Nightfly colorscheme

## Requirements

- Neovim >= 0.12
- Git
- Tree-sitter CLI >= 0.26.1
- C compiler
- Make
- Node.js and npm
- Ripgrep
- fd
- curl
- tar
- unzip
- Nerd Font (recommended)

## Architecture

```text
.
├── init.lua
├── lazy-lock.json
└── lua/
    └── tarik/
        ├── config/
        │   └── lazy.lua
        ├── core/
        │   ├── keymaps.lua
        │   └── options.lua
        └── plugins/
            ├── colorscheme.lua
            ├── editing.lua
            ├── formatting.lua
            ├── navigation.lua
            ├── lualine.lua
            ├── nvim-cmp.lua
            ├── nvim-tree.lua
            ├── snacks.lua
            ├── telescope.lua
            ├── treesitter.lua
            └── lsp/
                ├── lspconfig.lua
                ├── lspsaga.lua
                └── mason.lua
```

## Language Support

| Language | Language Server |
| --- | --- |
| TypeScript / JavaScript | tsc |
| Lua | lua_ls |
| HTML | html |
| CSS | cssls |
| Tailwind CSS | tailwindcss |
| JavaScript / TypeScript / JSON / CSS | biome |

## Formatting

- Lua: StyLua
- JavaScript / TypeScript / JSON / CSS: Biome or Prettier
- Other languages: LSP fallback when available

Project configuration determines formatter availability.
Biome takes precedence when both formatters are available.

Formatting is triggered manually rather than on save.

## Keymaps

The leader key is Space.

| Keymap | Description |
| --- | --- |
| Space + e | Toggle file explorer |
| Space + ff | Find files |
| Space + fs | Search text |
| Space + fc | Search current word |
| Space + fb | Find buffers |
| Space + fh | Find help |
| Space + fm | Format file |
| Space + rf | Rename file |
| Space + rn | Rename symbol |
| Space + ca | Code action |
| Space + d | Cursor diagnostics |
| Space + D | Line diagnostics |
| Space + o | Symbol outline |
| Space + sv | Vertical split |
| Space + sh | Horizontal split |
| Space + sm | Toggle window maximization |
| gd | Peek definition |
| gf | Find references |
| K | Hover documentation |
| gcc | Toggle line comment |
| jk | Exit insert mode |

File rename updates references when supported by the
active language server.

## Installation

Place this configuration in `~/.config/nvim`.

Back up any existing configuration before replacing it.

Install the required system dependencies and start Neovim.

Lazy.nvim bootstraps automatically and Mason installs
the configured language servers.

Install StyLua separately through Mason:

```vim
:MasonInstall stylua
```

## Health Checks

```vim
:checkhealth
:checkhealth vim.lsp
:checkhealth vim.deprecated
:checkhealth nvim-treesitter
:ConformInfo
```

## Design Principles

- Native functionality first.
- Plugins when necessary.
- Custom code as a last resort.
- Clear separation of responsibilities.
- Project-specific tooling.
- Avoid unnecessary abstractions.

## Development Environment

Currently developed and tested on macOS (Apple Silicon).
