return {
  parsers = { 'lua', 'luadoc' },
  servers = {
    lua_ls = {
      settings = {
        Lua = {
          completion = { callSnippet = 'Replace' },
        },
      },
    },
  },
  tools = { 'lua-language-server', 'stylua' },
  formatters = { lua = { 'stylua' } },
  plugins = {
    {
      'folke/lazydev.nvim',
      ft = 'lua',
      opts = {
        library = {
          { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
        },
      },
    },
  },
}
