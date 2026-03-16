-- Panda Syntax colorscheme for Neovim
-- Based on Panda Syntax theme

local highlights = {}

local colors = {
  bg_dark = "#242526",
  bg = "#292A2B",
  fg = "#E6E6E6",
  fg_dark = "#757575",
  purple = "#B084EB",
  blue = "#45A9F9",
  cyan = "#19f9d8",
  pink = "#FF75B5",
  red = "#FF2C6D",
  orange = "#FFB86C",
  yellow = "#FFCC95",
}

local function hl(group, opts)
  highlights[group] = opts
end

-- Syntax groups
hl("Comment", { fg = colors.fg_dark, italic = true })
hl("Constant", { fg = colors.cyan })
hl("String", { fg = colors.green })
hl("Character", { fg = colors.pink })
hl("Number", { fg = colors.orange })
hl("Boolean", { fg = colors.orange })
hl("Float", { fg = colors.orange })
hl("Identifier", { fg = colors.pink })
hl("Function", { fg = colors.blue })
hl("Statement", { fg = colors.purple })
hl("Conditional", { fg = colors.purple })
hl("Repeat", { fg = colors.purple })
hl("Label", { fg = colors.purple })
hl("Operator", { fg = colors.fg })
hl("Keyword", { fg = colors.pink })
hl("Exception", { fg = colors.purple })
hl("Preproc", { fg = colors.yellow })
hl("Include", { fg = colors.blue })
hl("Define", { fg = colors.purple })
hl("Title", { fg = colors.cyan })
hl("Structure", { fg = colors.yellow })
hl("Typedef", { fg = colors.yellow })
hl("Type", { fg = colors.yellow })
hl("StorageClass", { fg = colors.yellow })
hl("Structure", { fg = colors.yellow })
hl("Field", { fg = colors.pink })
hl("Property", { fg = colors.pink })

-- PHP specific
hl("phpFunctions", { fg = colors.blue })
hl("phpMethods", { fg = colors.cyan })
hl("phpClasses", { fg = colors.pink })
hl("phpStructs", { fg = colors.yellow })

-- HTML/JSX
hl("Tag", { fg = colors.pink })
hl("Name", { fg = colors.pink })
hl("Attribute", { fg = colors.orange })
hl("AttributeName", { fg = colors.orange })
hl("AttributeValue", { fg = colors.cyan })
hl("String", { fg = colors.cyan })

-- Treesitter
hl("@keyword", { fg = colors.pink })
hl("@function", { fg = colors.blue })
hl("@function.call", { fg = colors.blue })
hl("@method", { fg = colors.blue })
hl("@method.call", { fg = colors.blue })
hl("@variable", { fg = colors.fg })
hl("@variable.builtin", { fg = colors.pink })
hl("@constant", { fg = colors.cyan })
hl("@string", { fg = colors.cyan })
hl("@number", { fg = colors.orange })
hl("@boolean", { fg = colors.orange })
hl("@type", { fg = colors.yellow })
hl("@type.builtin", { fg = colors.yellow })
hl("@property", { fg = colors.pink })
hl("@punctuation", { fg = colors.fg_dark })
hl("@operator", { fg = colors.fg })
hl("@comment", { fg = colors.fg_dark, italic = true })
hl("@tag", { fg = colors.pink })
hl("@tag.attribute", { fg = colors.orange })

-- UI groups
hl("Normal", { fg = colors.fg, bg = colors.bg })
hl("NormalFloat", { fg = colors.fg, bg = colors.bg_dark })
hl("FloatBorder", { fg = colors.fg_dark, bg = colors.bg_dark })
hl("CursorLine", { bg = colors.bg_dark })
hl("CursorLineNr", { fg = colors.fg, bold = true })
hl("LineNr", { fg = colors.fg_dark })
hl("Cursor", { fg = colors.bg, bg = colors.fg })
hl("Visual", { bg = "#3E4250" })
hl("IncSearch", { fg = colors.bg, bg = colors.orange })
hl("Search", { fg = colors.bg, bg = colors.orange, bold = true })
hl("MatchParen", { bg = "#3E4250", bold = true })

-- Statusline
hl("StatusLine", { fg = colors.fg, bg = colors.bg_dark })
hl("StatusLineNC", { fg = colors.fg_dark, bg = colors.bg_dark })
hl("StatusLineTerm", { fg = colors.fg, bg = colors.bg_dark })
hl("StatusLineTermNC", { fg = colors.fg_dark, bg = colors.bg_dark })

-- Tabline
hl("TabLine", { fg = colors.fg, bg = colors.bg_dark })
hl("TabLineFill", { fg = colors.fg, bg = colors.bg_dark })
hl("TabLineSel", { fg = colors.bg, bg = colors.purple })

-- VertSplit
hl("VertSplit", { fg = colors.bg_dark, bg = colors.bg_dark })
hl("WinSeparator", { fg = colors.bg_dark, bg = colors.bg_dark })

-- Fold
hl("Folded", { fg = colors.fg_dark, bg = colors.bg_dark })
hl("FoldColumn", { fg = colors.fg_dark })

-- SignColumn
hl("SignColumn", { fg = colors.fg, bg = colors.bg })

-- Diagnostic
hl("DiagnosticError", { fg = colors.red })
hl("DiagnosticWarn", { fg = colors.yellow })
hl("DiagnosticInfo", { fg = colors.blue })
hl("DiagnosticHint", { fg = colors.fg_dark })

hl("@diagnostic.error", { fg = colors.red })
hl("@diagnostic.warn", { fg = colors.yellow })
hl("@diagnostic.info", { fg = colors.blue })
hl("@diagnostic.hint", { fg = colors.fg_dark })

-- LSP
hl("LspReferenceText", { bg = "#3E4250" })
hl("LspReferenceRead", { bg = "#3E4250" })
hl("LspReferenceWrite", { bg = "#3E4250" })

-- Pmenu
hl("Pmenu", { fg = colors.fg, bg = colors.bg_dark })
hl("PmenuSel", { fg = colors.bg, bg = colors.purple })
hl("PmenuSbar", { bg = colors.bg })
hl("PmenuThumb", { bg = colors.fg_dark })

-- Wild menu
hl("WildMenu", { fg = colors.bg, bg = colors.purple })

-- Misc
hl("NonText", { fg = colors.fg_dark })
hl("EndOfBuffer", { fg = colors.fg_dark })
hl("Directory", { fg = colors.blue })
hl("SpecialKey", { fg = colors.fg_dark })
hl("Title", { fg = colors.cyan, bold = true })
hl("Error", { fg = colors.red })
hl("WarningMsg", { fg = colors.yellow })
hl("MoreMsg", { fg = colors.blue })
hl("Question", { fg = colors.purple })
hl("ModeMsg", { fg = colors.fg })

-- Git signs
hl("GitSignsAdd", { fg = colors.cyan })
hl("GitSignsChange", { fg = colors.yellow })
hl("GitSignsDelete", { fg = colors.red })

-- Neo-tree
hl("NeoTreeFileName", { fg = colors.fg })
hl("NeoTreeFileIcon", { fg = colors.fg_dark })
hl("NeoTreeDirectoryIcon", { fg = colors.blue })
hl("NeoTreeDirectoryName", { fg = colors.blue })
hl("NeoTreeRootName", { fg = colors.fg, bold = true })
hl("NeoTreeNormal", { fg = colors.fg, bg = colors.bg })
hl("NeoTreeNormalNC", { fg = colors.fg, bg = colors.bg_dark })

-- Telescope
hl("TelescopeNormal", { fg = colors.fg, bg = colors.bg_dark })
hl("TelescopeBorder", { fg = colors.fg_dark, bg = colors.bg_dark })
hl("TelescopePromptNormal", { fg = colors.fg, bg = colors.bg_dark })
hl("TelescopePromptBorder", { fg = colors.fg_dark, bg = colors.bg_dark })
hl("TelescopeSelection", { fg = colors.bg, bg = colors.purple })
hl("TelescopeSelectionCaret", { fg = colors.purple, bg = colors.purple })

-- Apply highlights
for group, opts in pairs(highlights) do
  vim.api.nvim_set_hl(0, group, opts)
end

-- Set background
vim.opt.background = "dark"
vim.cmd("hi clear")

-- Airline theme compatibility
vim.g.airline_theme = "panda"

-- Lualine theme
require("lualine").setup({
  options = {
    theme = "auto",
  },
})
