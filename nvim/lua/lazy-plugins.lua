local languages = require 'languages'

local specs = {
  'tpope/vim-sleuth',
  -- 'tribela/vim-transparent',
  require 'kickstart/plugins/gitsigns',
  require 'kickstart/plugins/which-key',
  require 'kickstart/plugins/telescope',
  require 'kickstart/plugins/lspconfig',
  require 'kickstart/plugins/conform', -- Used as formatter
  require 'kickstart/plugins/cmp',
  require 'kickstart/plugins/themes',
  require 'kickstart/plugins/fzf-lua',
  require 'kickstart/plugins/todo-comments',
  require 'kickstart/plugins/treesitter',
  require 'kickstart.plugins.autopairs',
  require 'kickstart.plugins.neo-tree',
  --  require 'kickstart/plugins/mini',
  -- require 'kickstart.plugins.debug',
  -- require 'kickstart.plugins.indent_line',
  -- require 'kickstart.plugins.lint',
}
vim.list_extend(specs, languages.plugins())
specs[#specs + 1] = { import = 'custom.plugins' }

require('lazy').setup(specs, {
  ui = {
    icons = vim.g.have_nerd_font and {} or {
      cmd = '⌘',
      config = '🛠',
      event = '📅',
      ft = '📂',
      init = '⚙',
      keys = '🗝',
      plugin = '🔌',
      runtime = '💻',
      require = '🌙',
      source = '📄',
      start = '🚀',
      task = '📌',
      lazy = '💤 ',
    },
  },
})

-- Registered after lazy.setup so lazy's FileType handler (which loads
-- nvim-jdtls / cmake-tools) runs before the add-on handlers.
languages.setup_handlers()

-- vim: ts=2 sts=2 sw=2 et
