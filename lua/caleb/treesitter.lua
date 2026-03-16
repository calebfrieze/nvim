-- Treesitter configuration
require("nvim-treesitter").setup({
  ensure_installed = {
    "typescript",
    "tsx",
    "javascript",
    "jsx",
    "json",
    "html",
    "css",
    "lua",
    "vim",
    "vimdoc",
  },
  sync_install = false,
  auto_install = true,
  highlight = {
    enable = true,
    additional_vim_regex_highlighting = false,
  },
  indent = {
    enable = true,
  },
  textobjects = {
    select = {
      enable = true,
      lookahead = true,
      keymaps = {
        ["af"] = "@function.outer",
        ["if"] = "@function.inner",
        ["ac"] = "@class.outer",
        ["ic"] = "@class.inner",
      },
    },
  },
})
