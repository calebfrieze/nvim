-- Keep lualine on the same palette as the editor without adjusting brightness.
local function color(group, key)
  return string.format("#%06x", vim.api.nvim_get_hl(0, { name = group, link = false })[key])
end

local bg = color("Normal", "bg")
local fg = color("Normal", "fg")
local raised = color("StatusLine", "bg")
local sidebar = color("StatusLineNC", "bg")
local muted = color("Comment", "fg")
local theme = {}
for mode, group in pairs({
  normal = "Special",
  insert = "String",
  visual = "Statement",
  replace = "DiagnosticError",
  command = "Constant",
  terminal = "Type",
}) do
  local accent = color(group, "fg")
  theme[mode] = {
    a = { fg = bg, bg = accent, gui = "bold" },
    b = { fg = accent, bg = sidebar },
    c = { fg = fg, bg = raised },
  }
end
theme.inactive = {
  a = { fg = muted, bg = sidebar },
  b = { fg = muted, bg = sidebar },
  c = { fg = muted, bg = sidebar },
}
return theme
