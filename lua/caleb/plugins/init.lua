-- lazy.nvim setup and plugin specifications
local plugins = {
  -- Package manager
  {
    "folke/lazy.nvim",
    version = "*",
  },

  -- LSP
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
  },
  {
    "jose-elias-alvarez/null-ls.nvim",
    dependencies = "nvim-lua/plenary.nvim",
  },

  -- Completion
  "hrsh7th/nvim-cmp",
  "hrsh7th/cmp-nvim-lsp",
  "hrsh7th/cmp-buffer",
  "hrsh7th/cmp-path",
  "L3MON4D3/LuaSnip",
  "saadparwaiz1/cmp_luasnip",

  -- Treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
  },
  "nvim-treesitter/nvim-treesitter-textobjects",

  -- Colorscheme
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
  },

  -- UI
  "nvim-lualine/lualine.nvim",
  "nvim-tree/nvim-tree.lua",
  "nvim-tree/nvim-web-devicons",
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = "nvim-web-devicons",
  },
  {
    "nvim-telescope/telescope.nvim",
    dependencies = "nvim-lua/plenary.nvim",
  },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
  },

  -- Git
  {
    "kdheepak/lazygit.nvim",
    cmd = { "LazyGit", "LazyGitConfig", "LazyGitCurrentFile", "LazyGitFilter", "LazyGitFilterCurrentFile" },
    dependencies = "nvim-lua/plenary.nvim",
  },

  -- Utilities
  "windwp/nvim-autopairs",
  "echasnovski/mini.comment",
  "stevearc/conform.nvim",
  {
    "rmagatti/auto-session",
    lazy = false,
    opts = {
      suppressed_dirs = { "~/", "~/Downloads" },
    },
  },
}

-- On Linux + omarchy, append the current theme's colorscheme plugin so
-- lazy.nvim installs it. No-op on macOS or anywhere omarchy isn't present.
local ok, omarchy = pcall(require, "caleb.omarchy")
if ok and omarchy.is_available() then
  for _, p in ipairs(omarchy.plugin_specs()) do
    table.insert(plugins, p)
  end
end

require("lazy").setup(plugins)
