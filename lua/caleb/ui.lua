-- UI configuration: nvim-tree, lualine
require("nvim-tree").setup({
  disable_netrw = true,
  hijack_netrw = true,
  open_on_tab = false,
  hijack_cursor = false,
  update_cwd = false,
  update_focused_file = {
    enable = true,
    update_cwd = false,
    ignore_list = {},
  },
  system_open = {
    cmd = nil,
    args = {},
  },
  diagnostics = {
    enable = true,
    show_on_dirs = false,
    show_on_open_dirs = true,
    debounce_delay = 50,
    icons = {
      hint = "󰠴 ",
      error = "󰈙 ",
      warning = "󰀦 ",
      info = "󰋽 ",
    },
  },
  filters = {
    dotfiles = false,
    git_clean = false,
    no_buffer = false,
    custom = { "node_modules", ".git", "dist", "build" },
    exclude = {},
  },
  git = {
    enable = true,
    ignore = true,
    timeout = 400,
  },
  view = {
    width = 40,
    side = "left",
    number = false,
    relativenumber = false,
    signcolumn = "yes",
  },
  renderer = {
    indent_markers = {
      enable = false,
    },
    icons = {
      webdev_colors = true,
      git_placement = "before",
      padding = " ",
      show = {
        file = true,
        folder = true,
        folder_arrow = true,
        git = true,
      },
      glyphs = {
        default = " ",
        symlink = " ",
        folder = {
          default = " ",
          open = " ",
          empty = " ",
          empty_open = " ",
          symlink = " ",
          symlink_open = " ",
        },
        git = {
          unstaged = "✖",
          staged = "",
          unmerged = "",
          renamed = "➜",
          untracked = "󰜌",
          deleted = "󰀌",
          ignored = "󰀌",
        },
      },
    },
  },
  actions = {
    use_system_clipboard = true,
    change_dir = {
      enable = true,
      global = false,
      restrict_above_cwd = false,
    },
    open_file = {
      quit_on_open = false,
      window_picker = {
        enable = true,
        picker = "default",
      },
    },
  },
})

require("lualine").setup({
  options = {
    theme = "auto",
    component_separators = "|",
    section_separators = "",
    globalstatus = true,
  },
})

-- Autopairs
require("nvim-autopairs").setup({})

-- Commenting
require("mini.comment").setup()
