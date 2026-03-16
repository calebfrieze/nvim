-- Which-key configuration
local wk = require("which-key")

wk.setup({
  plugins = {
    marks = true,
    registers = true,
    spelling = {
      enabled = true,
      suggestions = 20,
    },
  },
  win = {
    padding = { 1, 2 },
    border = "rounded",
  },
  layout = {
    width = { min = 20 },
    spacing = 3,
  },
})

wk.add({
  { "<leader>e", group = "file explorer" },
  { "<leader>w", group = "write/save" },
  { "<leader>q", group = "quit" },
  { "<leader>x", group = "close buffer" },
  { "<leader>f", group = "telescope" },
  { "<leader>g", group = "git" },
  { "<leader>s", group = "search" },

  -- File explorer
  { "<leader>e", ":NvimTreeToggle<CR>", desc = "Toggle file explorer" },

  -- Write/Quit
  { "<leader>w", ":w<CR>", desc = "Save file" },
  { "<leader>q", ":q<CR>", desc = "Quit" },
  { "<leader>x", ":bd<CR>", desc = "Close buffer" },

  -- Search
  { "<leader>s", "<cmd>Telescope live_grep<CR>", desc = "Global search" },

  -- Telescope
  { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files" },
  { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Live grep" },
  { "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Find buffers" },
  { "<leader>fh", "<cmd>Telescope help_tags<CR>", desc = "Help tags" },
  { "<leader>fr", "<cmd>Telescope oldfiles<CR>", desc = "Recent files" },
})
