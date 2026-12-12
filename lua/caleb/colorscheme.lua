-- Colorscheme.
-- On Linux + omarchy: defer to whichever theme omarchy currently has set.
-- On macOS: match Rex's Velvet Dusk theme.

local ok, omarchy = pcall(require, "caleb.omarchy")
if ok and omarchy.is_available() then
  omarchy.setup_command()
  if omarchy.apply() then return end
end

if vim.fn.has("mac") == 1 then
  vim.opt.termguicolors = true
  vim.opt.background = "dark"
  vim.cmd.colorscheme("velvet-dusk")
  return
end

-- Otherwise use the local Uplinq theme when installed.
local uplinq = vim.fn.expand("~/projects/themes/nvim")
if vim.fn.isdirectory(uplinq) == 1 then
  vim.opt.runtimepath:prepend(uplinq)
  vim.opt.termguicolors = true
  vim.cmd.colorscheme("uplinq")
  return
end

-- Fallback for machines without the themes folder.
require("tokyonight").setup({
  style = "night",
  transparent = false,
  terminal_colors = true,
  styles = {
    sidebars = "dark",
    floats = "dark",
  },
})

vim.opt.background = "dark"
vim.cmd.colorscheme("tokyonight-night")
