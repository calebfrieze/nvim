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

local function delete_current_buffer()
  local current = vim.api.nvim_get_current_buf()
  local buffers = vim.fn.getbufinfo({ buflisted = 1 })

  if #buffers > 1 then
    for index, buffer in ipairs(buffers) do
      if buffer.bufnr == current then
        local next_buffer = buffers[index % #buffers + 1]
        vim.api.nvim_set_current_buf(next_buffer.bufnr)
        break
      end
    end
  end

  vim.cmd.bdelete(current)
end

map("n", "<leader>bd", delete_current_buffer, { desc = "Delete current buffer" })

-- Stay in indent mode
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })
map("v", "<Tab>", ">gv", { desc = "Indent right" })
map("v", "<S-Tab>", "<gv", { desc = "Indent left" })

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

-- LazyGit
map("n", "<leader>gg", ":LazyGit<CR>", { desc = "Open LazyGit" })

-- Git blame
map("n", "<leader>gb", function()
  local line = vim.fn.line(".")
  local col = vim.fn.col(".")
  local file = vim.fn.expand("%:p")
  if file == "" then return end
  local blame = vim.fn.system(string.format("git blame -L %d,%d %s 2>/dev/null", line, line, vim.fn.shellescape(file)))
  if vim.v.shell_error ~= 0 or blame == "" then
    vim.notify("Not a git file or no blame", vim.log.levels.INFO)
    return
  end
  local hash = vim.trim(string.match(blame, "^%x+") or "")
  local author = vim.trim(string.match(blame, "%(%s*([^)]+)") or "")
  local date = vim.trim(string.match(blame, "%d%d%d%d%-%d%d%-%d%d%s+%d%d:%d%d:%d%d") or "")
  local summary = string.match(blame, "%) (.+)") or ""
  summary = summary:gsub("\n", " ")
  local lines = {
    "Hash: " .. string.format("%.7s", hash),
    "Author: " .. author,
    "Date: " .. date,
    "Summary: " .. summary,
  }
  local width = math.max(60, vim.fn.strdisplaywidth(table.concat(lines, "\n")))
  local height = #lines
  local win_opts = {
    relative = "cursor",
    width = width,
    height = height,
    row = 1,
    col = 0,
    border = "rounded",
    style = "minimal",
  }
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  local win_id = vim.api.nvim_open_win(buf, false, win_opts)
  local orig_line = line
  vim.api.nvim_create_autocmd("CursorMoved", {
    callback = function()
      if vim.fn.line(".") ~= orig_line then
        pcall(vim.api.nvim_win_close, win_id, true)
      end
    end,
    once = true,
  })
end, { desc = "Show git blame for current line" })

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
