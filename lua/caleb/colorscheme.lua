-- Colorscheme.
-- On Linux + omarchy: defer to whichever theme omarchy currently has set.
-- Anywhere else (macOS): fall through to the inline Panda Syntax highlights.

local ok, omarchy = pcall(require, "caleb.omarchy")
if ok and omarchy.is_available() then
  omarchy.setup_command()
  if omarchy.apply() then return end
end

local colors = {
  bg_dark = "#0F1115",
  bg = "#14161A",
  fg = "#E6E6E6",
  fg_dark = "#757575",
  purple = "#B084EB",
  blue = "#45A9F9",
  cyan = "#19f9d8",
  pink = "#FF75B5",
  red = "#FF2C6D",
  orange = "#FFB86C",
  yellow = "#FFCC95",
  light_blue = "#6FC1FF",
  light_pink = "#FF9AC1",
  light_red = "#FF4B82",
  steel_gray = "#3E4250",
}

local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- UI groups
hl("Normal", { fg = colors.fg, bg = colors.bg })
hl("NormalFloat", { fg = colors.fg, bg = colors.bg_dark })
hl("FloatBorder", { fg = colors.fg_dark, bg = colors.bg_dark })
hl("CursorLine", { bg = colors.bg_dark })
hl("CursorLineNr", { fg = colors.fg, bold = true })
hl("LineNr", { fg = colors.fg_dark })
hl("Visual", { bg = colors.steel_gray })
hl("Search", { fg = colors.bg, bg = colors.orange, bold = true })
hl("IncSearch", { fg = colors.bg, bg = colors.orange })
hl("MatchParen", { bg = colors.steel_gray, bold = true })

-- Statusline
hl("StatusLine", { fg = colors.fg, bg = colors.bg_dark })
hl("StatusLineNC", { fg = colors.fg_dark, bg = colors.bg_dark })

-- VertSplit
hl("VertSplit", { fg = colors.bg_dark, bg = colors.bg_dark })
hl("WinSeparator", { fg = colors.bg_dark, bg = colors.bg_dark })

-- Diagnostic (Panda colors)
hl("DiagnosticError", { fg = colors.light_red })
hl("DiagnosticWarn", { fg = colors.yellow })
hl("DiagnosticInfo", { fg = colors.light_blue })
hl("DiagnosticHint", { fg = colors.fg_dark })

-- Pmenu
hl("Pmenu", { fg = colors.fg, bg = colors.bg_dark })
hl("PmenuSel", { fg = colors.bg, bg = colors.purple })

-- Misc
hl("NonText", { fg = colors.fg_dark })
hl("EndOfBuffer", { fg = colors.fg_dark })
hl("Directory", { fg = colors.blue })

-- Git signs
hl("GitSignsAdd", { fg = colors.cyan })
hl("GitSignsChange", { fg = colors.yellow })
hl("GitSignsDelete", { fg = colors.light_red })

-- nvim-tree
hl("NvimTreeNormal", { fg = colors.fg, bg = colors.bg })
hl("NvimTreeFolderName", { fg = colors.blue })
hl("NvimTreeFileName", { fg = colors.fg })
hl("NvimTreeLineNr", { fg = colors.fg_dark })

-- Telescope
hl("TelescopeNormal", { fg = colors.fg, bg = colors.bg_dark })
hl("TelescopeBorder", { fg = colors.fg_dark, bg = colors.bg_dark })
hl("TelescopeSelection", { fg = colors.bg, bg = colors.purple })

-- Treesitter / Syntax
hl("@keyword", { fg = colors.pink })
hl("@function", { fg = colors.blue })
hl("@method", { fg = colors.blue })
hl("@string", { fg = colors.cyan })
hl("@number", { fg = colors.orange })
hl("@type", { fg = colors.yellow })
hl("@type.builtin", { fg = colors.yellow })
hl("@property", { fg = colors.pink })
hl("@variable", { fg = colors.fg })
hl("@comment", { fg = colors.fg_dark, italic = true })
hl("@operator", { fg = colors.fg })

-- Basic syntax
hl("Comment", { fg = colors.fg_dark, italic = true })
hl("String", { fg = colors.cyan })
hl("Function", { fg = colors.blue })
hl("Keyword", { fg = colors.pink })
hl("Type", { fg = colors.yellow })
hl("Number", { fg = colors.orange })

-- Set background
vim.opt.background = "dark"
