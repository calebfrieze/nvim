-- Omarchy theme integration. Linux-only.
-- Reads ~/.config/omarchy/current/theme/neovim.lua (a symlink that omarchy
-- repoints when you run `omarchy-theme-set X`) and exposes its plugin spec
-- and colorscheme name to the rest of the config.

local M = {}

local theme_file = vim.fn.expand("~/.config/omarchy/current/theme/neovim.lua")

function M.is_available()
  if vim.loop.os_uname().sysname ~= "Linux" then return false end
  return vim.fn.filereadable(theme_file) == 1
end

local function read_spec()
  local ok, spec = pcall(dofile, theme_file)
  if not ok or type(spec) ~= "table" then return nil end
  return spec
end

-- The LazyVim entry's `opts.colorscheme` is either a string (theme references
-- a colorscheme plugin) or a function (newer themes like waveform-dark
-- inline all their highlights). Returns whichever it is, or nil.
local function colorscheme_value()
  local spec = read_spec()
  if not spec then return nil end
  for _, entry in ipairs(spec) do
    if type(entry) == "table"
      and entry[1] == "LazyVim/LazyVim"
      and type(entry.opts) == "table"
      and entry.opts.colorscheme then
      return entry.opts.colorscheme
    end
  end
  return nil
end

function M.colorscheme_name()
  local cs = colorscheme_value()
  if type(cs) == "string" then return cs end
  if type(cs) == "function" then return "<inline>" end
  return nil
end

-- Theme-specific engine plugin overrides. hackerman.nvim ships only a thin
-- colors/hackerman.lua that calls require("aether").load{ base00 = ..., ... }
-- — those base16 keys are only honored on aether's `main` branch (the v3
-- branch omarchy ships ignores them and renders aether defaults). Force
-- main here so hackerman's palette actually takes effect.
local extra_specs_for = {
  ["bjarneo/hackerman.nvim"] = {
    { "bjarneo/aether.nvim", branch = "main", lazy = false, priority = 1000 },
  },
}

-- Plugin specs from the omarchy theme file, minus the LazyVim entry
-- (this config is plain lazy.nvim, not LazyVim — we just need the
-- colorscheme plugin itself to be installed).
function M.plugin_specs()
  local spec = read_spec()
  if not spec then return {} end
  local result = {}
  for _, entry in ipairs(spec) do
    if type(entry) == "table" and entry[1] and entry[1] ~= "LazyVim/LazyVim" then
      table.insert(result, entry)
      for _, extra in ipairs(extra_specs_for[entry[1]] or {}) do
        table.insert(result, extra)
      end
    end
  end
  return result
end

function M.apply()
  local cs = colorscheme_value()
  if type(cs) == "string" then
    return pcall(vim.cmd.colorscheme, cs)
  elseif type(cs) == "function" then
    -- Newer themes (e.g. waveform-dark) inline all highlight setup in a
    -- function. The function is expected to set vim.g.colors_name itself.
    return pcall(cs)
  end
  return false
end

-- Re-read the theme file and re-apply. Useful after `omarchy-theme-set X`
-- in another terminal — run :OmarchyReloadTheme without restarting nvim.
function M.setup_command()
  vim.api.nvim_create_user_command("OmarchyReloadTheme", function()
    if M.apply() then
      vim.notify("Reloaded omarchy theme: " .. (M.colorscheme_name() or "?"))
    else
      vim.notify("Could not reload omarchy theme (plugin missing? run :Lazy sync)",
        vim.log.levels.WARN)
    end
  end, { desc = "Reapply colorscheme from omarchy current theme" })
end

return M
