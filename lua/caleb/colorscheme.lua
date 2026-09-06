-- Colorscheme.
-- On Linux + omarchy: defer to whichever theme omarchy currently has set.
-- Anywhere else (macOS): fall through to Tokyo Night.

local ok, omarchy = pcall(require, "caleb.omarchy")
if ok and omarchy.is_available() then
  omarchy.setup_command()
  if omarchy.apply() then return end
end

-- Colorscheme: Tokyo Night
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
