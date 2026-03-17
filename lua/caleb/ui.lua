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
    ignore = false,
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
  on_attach = function(bufnr)
    local api = require("nvim-tree.api")
    api.config.mappings.default_on_attach(bufnr)
  end,
})

require("lualine").setup({
  options = {
    theme = "auto",
    component_separators = "|",
    section_separators = "",
    globalstatus = true,
  },
})

-- Bufferline
require("bufferline").setup({
  options = {
    numbers = "none",
    close_command = "bd",
    right_mouse_command = "bd",
    diagnostics = "nvim_lsp",
    always_show_bufferline = false,
    diagnostics_indicator = function(_, _, diag)
      local icons = {
        error = "󰈙",
        warn = "󰀦",
        info = "󰋽",
        hint = "󰠴",
      }
      local ret = (diag.error and icons.error .. diag.error .. " ") or (diag.warning and icons.warn .. diag.warning .. " ") or ""
      return vim.trim(ret)
    end,
    offsets = {
      {
        filetype = "NvimTree",
        text = "NvimTree",
        highlight = "Directory",
        text_align = "left",
      },
    },
    separator_style = "thin",
    indicator = {
      style = "icon",
      icon = "▎",
    },
    buffer_close_icon = "󰅖",
    modified_icon = "●",
    close_icon = "󰅖",
    left_trunc_marker = "󰜌",
    right_trunc_marker = "󰜌",
  },
})

-- Autopairs
require("nvim-autopairs").setup({})

-- Commenting
require("mini.comment").setup()
