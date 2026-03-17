-- Keybindings

-- Basic keymaps
local map = vim.keymap.set

-- Better window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Navigate to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Navigate to below window" })
map("n", "<C-k>", "<C-w>k", { desc = "Navigate to above window" })
map("n", "<C-l>", "<C-w>l", { desc = "Navigate to right window" })

-- Resize windows
map("n", "<C-Up>", ":resize -2<CR>", { desc = "Resize window up" })
map("n", "<C-Down>", ":resize +2<CR>", { desc = "Resize window down" })
map("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Resize window left" })
map("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Resize window right" })

-- Navigate buffers
map("n", "<S-l>", ":bnext<CR>", { desc = "Next buffer" })
map("n", "<S-h>", ":bprevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>bp", ":BufferLineTogglePin<CR>", { desc = "Toggle pin buffer" })
map("n", "<leader>bP", ":BufferLineGroupClose ungrouped<CR>", { desc = "Close unpinned buffers" })
map("n", "<leader>bo", ":BufferLineCloseOthers<CR>", { desc = "Close other buffers" })

-- Stay in indent mode
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })

-- Move text up/down
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move text down" })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move text up" })

-- Diagnostics navigation
map("n", "]e", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "[e", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
map("n", "]w", function() vim.diagnostic.goto_next({ severity = vim.diagnostic.severity.WARN }) end, { desc = "Next warning" })
map("n", "[w", function() vim.diagnostic.goto_prev({ severity = vim.diagnostic.severity.WARN }) end, { desc = "Previous warning" })

-- Leader keybindings
map("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle file explorer" })
map("n", "<leader>w", ":w<CR>", { desc = "Save file" })
map("n", "<leader>q", ":q<CR>", { desc = "Quit" })
map("n", "<leader>x", ":bd<CR>", { desc = "Close buffer" })
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Show diagnostics" })

-- LSP keymaps (handled by lspconfig, but can add custom here)
local function organize_imports()
  vim.lsp.buf.code_action({
    context = { only = { "source.organizeImports" } },
    apply = true,
  })
end

local function remove_unused()
  vim.lsp.buf.code_action({
    context = { only = { "source.removeUnused.ts", "source.removeUnused.tsx" } },
    apply = true,
  })
end

local lsp_keymaps = function(bufnr)
  local bufmap = function(mode, lhs, rhs)
    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true })
  end

  bufmap("n", "gd", vim.lsp.buf.definition)
  bufmap("n", "gD", vim.lsp.buf.declaration)
  bufmap("n", "gr", vim.lsp.buf.references)
  bufmap("n", "gi", vim.lsp.buf.implementation)
  bufmap("n", "K", vim.lsp.buf.hover)
  bufmap("n", "<leader>rn", vim.lsp.buf.rename)
  bufmap("n", "<leader>ca", vim.lsp.buf.code_action)
  bufmap("n", "<leader>co", organize_imports, { desc = "Organize imports" })
  bufmap("n", "<leader>cu", remove_unused, { desc = "Remove unused imports" })
end

-- Auto-setup lsp keymaps when LSP attaches
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local bufnr = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client.name then
      lsp_keymaps(bufnr)
    end
  end,
})
