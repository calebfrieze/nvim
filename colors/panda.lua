-- Panda Syntax colorscheme for Neovim
-- Based on Panda Syntax theme (https://github.com/PandaTheme/panda-syntax-vscode)

local highlights = {}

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
  highlights[group] = opts
end

-- Syntax groups
hl("Comment", { fg = colors.fg_dark, italic = true })
hl("Constant", { fg = colors.cyan })
hl("String", { fg = colors.cyan })
hl("Character", { fg = colors.pink })
hl("Number", { fg = colors.orange })
hl("Boolean", { fg = colors.orange })
hl("Float", { fg = colors.orange })
hl("Identifier", { fg = colors.fg })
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
hl("Title", { fg = colors.cyan, bold = true })
hl("Structure", { fg = colors.yellow })
hl("Typedef", { fg = colors.yellow })
hl("Type", { fg = colors.yellow })
hl("StorageClass", { fg = colors.yellow })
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

-- Treesitter
hl("@keyword", { fg = colors.pink })
hl("@keyword.control", { fg = colors.purple })
hl("@function", { fg = colors.blue })
hl("@function.call", { fg = colors.blue })
hl("@method", { fg = colors.blue })
hl("@method.call", { fg = colors.blue })
hl("@variable", { fg = colors.fg })
hl("@variable.builtin", { fg = colors.pink })
hl("@constant", { fg = colors.cyan })
hl("@constant.builtin", { fg = colors.orange })
hl("@string", { fg = colors.cyan })
hl("@string.escape", { fg = colors.pink })
hl("@number", { fg = colors.orange })
hl("@boolean", { fg = colors.orange })
hl("@type", { fg = colors.yellow })
hl("@type.builtin", { fg = colors.yellow })
hl("@property", { fg = colors.pink })
hl("@punctuation", { fg = colors.fg_dark })
hl("@punctuation.bracket", { fg = colors.fg_dark })
hl("@operator", { fg = colors.fg })
hl("@comment", { fg = colors.fg_dark, italic = true })
hl("@tag", { fg = colors.pink })
hl("@tag.attribute", { fg = colors.orange })
hl("@tag.delimiter", { fg = colors.fg_dark })

-- JS/TS specific
hl("@variable.parameter", { fg = colors.light_pink })
hl("@function.method", { fg = colors.blue })
hl("@constructor", { fg = colors.yellow })

-- UI groups
hl("Normal", { fg = colors.fg, bg = colors.bg })
hl("NormalFloat", { fg = colors.fg, bg = colors.bg_dark })
hl("FloatBorder", { fg = colors.fg_dark, bg = colors.bg_dark })
hl("CursorLine", { bg = colors.bg_dark })
hl("CursorLineNr", { fg = colors.fg, bold = true })
hl("LineNr", { fg = colors.fg_dark })
hl("Cursor", { fg = colors.bg, bg = colors.fg })
hl("Visual", { bg = colors.steel_gray })
hl("IncSearch", { fg = colors.bg, bg = colors.orange })
hl("Search", { fg = colors.bg, bg = colors.orange, bold = true })
hl("MatchParen", { bg = colors.steel_gray, bold = true })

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

-- Diagnostic (Panda colors)
hl("DiagnosticError", { fg = colors.light_red })
hl("DiagnosticWarn", { fg = colors.yellow })
hl("DiagnosticInfo", { fg = colors.light_blue })
hl("DiagnosticHint", { fg = colors.fg_dark })

hl("DiagnosticUnderlineError", { sp = colors.light_red, undercurl = true })
hl("DiagnosticUnderlineWarn", { sp = colors.yellow, undercurl = true })
hl("DiagnosticUnderlineInfo", { sp = colors.light_blue, undercurl = true })
hl("DiagnosticUnderlineHint", { sp = colors.fg_dark, undercurl = true })

hl("@diagnostic.error", { fg = colors.light_red })
hl("@diagnostic.warn", { fg = colors.yellow })
hl("@diagnostic.info", { fg = colors.light_blue })
hl("@diagnostic.hint", { fg = colors.fg_dark })

-- LSP
hl("LspReferenceText", { bg = colors.steel_gray })
hl("LspReferenceRead", { bg = colors.steel_gray })
hl("LspReferenceWrite", { bg = colors.steel_gray })
hl("LspInlayHint", { fg = colors.fg_dark })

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
hl("Error", { fg = colors.light_red })
hl("WarningMsg", { fg = colors.yellow })
hl("MoreMsg", { fg = colors.blue })
hl("Question", { fg = colors.purple })
hl("ModeMsg", { fg = colors.fg })

-- Git signs (Panda colors)
hl("GitSignsAdd", { fg = colors.cyan })
hl("GitSignsChange", { fg = colors.yellow })
hl("GitSignsDelete", { fg = colors.light_red })
hl("GitSignsAddInline", { fg = colors.cyan })
hl("GitSignsChangeInline", { fg = colors.yellow })
hl("GitSignsDeleteInline", { fg = colors.light_red })

-- Which-key
hl("WhichKey", { fg = colors.purple })
hl("WhichKeyGroup", { fg = colors.blue })
hl("WhichKeyDesc", { fg = colors.fg })
hl("WhichKeySeparator", { fg = colors.fg_dark })

-- nvim-tree (NvimTree overrides)
hl("NvimTreeNormal", { fg = colors.fg, bg = colors.bg })
hl("NvimTreeStatusLine", { fg = colors.fg, bg = colors.bg_dark })
hl("NvimTreeStatusLineNC", { fg = colors.fg_dark, bg = colors.bg_dark })
hl("NvimTreeWinSeparator", { fg = colors.bg_dark, bg = colors.bg_dark })
hl("NvimTreeCursorLine", { bg = colors.bg_dark })
hl("NvimTreeLineNr", { fg = colors.fg_dark })
hl("NvimTreeFolderName", { fg = colors.blue })
hl("NvimTreeOpenedFolderName", { fg = colors.blue, bold = true })
hl("NvimTreeFileName", { fg = colors.fg })
hl("NvimTreeFileIcon", { fg = colors.fg_dark })
hl("NvimTreeRootFolder", { fg = colors.fg, bold = true })
hl("NvimTreeEmptyFolderName", { fg = colors.fg_dark })
hl("NvimTreeSymlink", { fg = colors.light_blue })

-- Telescope (Panda colors)
hl("TelescopeNormal", { fg = colors.fg, bg = colors.bg_dark })
hl("TelescopeBorder", { fg = colors.fg_dark, bg = colors.bg_dark })
hl("TelescopePromptNormal", { fg = colors.fg, bg = colors.bg_dark })
hl("TelescopePromptBorder", { fg = colors.fg_dark, bg = colors.bg_dark })
hl("TelescopeSelection", { fg = colors.bg, bg = colors.purple })
hl("TelescopeSelectionCaret", { fg = colors.purple, bg = colors.purple })
hl("TelescopeMatching", { fg = colors.cyan, bold = true })
hl("TelescopePromptPrefix", { fg = colors.purple })

-- Apply highlights
for group, opts in pairs(highlights) do
  vim.api.nvim_set_hl(0, group, opts)
end

-- Set background
vim.opt.background = "dark"
vim.cmd("hi clear")

-- Lualine theme
require("lualine").setup({
  options = {
    theme = "panda",
  },
})
