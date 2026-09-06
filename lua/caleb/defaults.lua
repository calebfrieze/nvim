-- Sensible defaults
local opt = vim.opt

-- Indentation
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.smartindent = true

-- Search
opt.incsearch = true
opt.hlsearch = true
opt.ignorecase = true
opt.smartcase = true

-- UI
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8

vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
  end,
})

-- Clipboard
opt.clipboard = "unnamedplus"

-- Mouse
opt.mouse = "a"

-- Split windows
opt.splitright = true
opt.splitbelow = true

-- Files
opt.fileencoding = "utf-8"
opt.swapfile = false
opt.backup = false
opt.writebackup = false

-- Performance
opt.updatetime = 50
opt.timeout = true
opt.timeoutlen = 300

-- Misc
opt.iskeyword:append("-")
opt.whichwrap:append("<>[]hl")
opt.fillchars:append({ eob = " " })
