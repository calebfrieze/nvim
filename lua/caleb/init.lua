-- Main entry point for caleb's nvim config
-- Load modules in order

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("caleb.plugins")       -- Package manager + plugins
require("caleb.defaults")     -- Sensible defaults
require("caleb.ui")            -- UI plugins (nvim-tree, lualine)
require("caleb.keymaps")       -- Keybindings
require("caleb.lsp")           -- LSP servers
require("caleb.treesitter")    -- Treesitter
require("caleb.completion")     -- Completion
require("caleb.telescope")     -- Telescope
require("caleb.whichkey")      -- Which-key
require("caleb.conform")       -- Conform (formatting)
require("caleb.colorscheme")   -- Colorscheme (load last)
