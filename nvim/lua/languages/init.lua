-- Loads enabled language add-ons and aggregates their language-specific pieces
-- (LSP servers, mason tools, formatters, treesitter parsers, plugins, ...).
-- The add-on contract is documented in lua/languages/README.md.
local M = {}

local cache

local function enabled_languages()
  return require('languages.config').enabled
end

local function add_unique(list, value)
  if not vim.tbl_contains(list, value) then
    list[#list + 1] = value
  end
end

-- Resolves `extends` depth-first so the parent's tables are merged first.
local function collect()
  if cache then
    return cache
  end

  local out = {
    modules = {},
    servers = {},
    server_names = {},
    tools = {},
    parsers = {},
    formatters = {},
    formatter_defs = {},
    plugins = {},
    on_ft = {},
  }
  local seen = {}

  local function add(name)
    if seen[name] then
      return
    end
    seen[name] = true

    local ok, mod = pcall(require, 'languages.' .. name)
    if not ok then
      error(('languages: addon %q not found (%s)'):format(name, mod))
    end

    for _, parent in ipairs(mod.extends or {}) do
      add(parent)
    end

    out.modules[#out.modules + 1] = mod

    for server, opts in pairs(mod.servers or {}) do
      out.servers[server] = vim.tbl_deep_extend('force', out.servers[server] or {}, opts)
    end
    for _, tool in ipairs(mod.tools or {}) do
      add_unique(out.tools, tool)
    end
    for _, parser in ipairs(mod.parsers or {}) do
      add_unique(out.parsers, parser)
    end
    for ft, list in pairs(mod.formatters or {}) do
      out.formatters[ft] = out.formatters[ft] or {}
      for _, name_ in ipairs(list) do
        add_unique(out.formatters[ft], name_)
      end
    end
    for formatter, def in pairs(mod.formatter_defs or {}) do
      out.formatter_defs[formatter] = def
    end
    for _, spec in ipairs(mod.plugins or {}) do
      out.plugins[#out.plugins + 1] = spec
    end
    for ft, handler in pairs(mod.on_ft or {}) do
      out.on_ft[ft] = out.on_ft[ft] or {}
      out.on_ft[ft][#out.on_ft[ft] + 1] = handler
    end
  end

  for _, name in ipairs(enabled_languages()) do
    add(name)
  end

  for name in pairs(out.servers) do
    out.server_names[#out.server_names + 1] = name
  end
  table.sort(out.server_names)

  cache = out
  return out
end

function M.servers()
  return collect().servers
end

function M.server_names()
  return collect().server_names
end

function M.tools()
  return collect().tools
end

function M.parsers()
  return collect().parsers
end

function M.formatters_by_ft()
  return collect().formatters
end

function M.formatter_defs()
  return collect().formatter_defs
end

function M.plugins()
  return collect().plugins
end

function M.null_ls_sources()
  local sources = {}
  for _, mod in ipairs(collect().modules) do
    if mod.null_ls then
      vim.list_extend(sources, mod.null_ls())
    end
  end
  return sources
end

function M.neotest_adapters()
  local adapters = {}
  for _, mod in ipairs(collect().modules) do
    if mod.neotest then
      adapters[#adapters + 1] = mod.neotest()
    end
  end
  return adapters
end

function M.neotest_filetypes()
  local fts = {}
  for _, mod in ipairs(collect().modules) do
    for _, ft in ipairs(mod.neotest_ft or {}) do
      add_unique(fts, ft)
    end
  end
  return fts
end

-- One autocmd dispatching buffer-local language setup (keymaps, jdtls attach, ...).
-- Must run after `require('lazy').setup()` so lazy's FileType handler loads the
-- add-on's plugins first (nvim-jdtls, cmake-tools).
function M.setup_handlers()
  vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('languages-ft', { clear = true }),
    callback = function(ev)
      for _, handler in ipairs(collect().on_ft[vim.bo[ev.buf].filetype] or {}) do
        local ok, err = pcall(handler, ev)
        if not ok then
          vim.notify('languages: ' .. err, vim.log.levels.ERROR)
        end
      end
    end,
  })
end

return M
