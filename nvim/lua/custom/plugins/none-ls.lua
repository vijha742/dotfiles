local languages = require 'languages'

return {
  {
    'nvimtools/none-ls.nvim',
    -- Formatting is owned by conform.nvim; none-ls only supplies diagnostics.
    config = function()
      require('null-ls').setup {
        sources = languages.null_ls_sources(),
      }
    end,
  },
}
