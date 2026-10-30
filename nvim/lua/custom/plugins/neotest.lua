local languages = require 'languages'
local fts = languages.neotest_filetypes()

-- Only load neotest when an enabled language add-on provides a test adapter.
if #fts == 0 then
  return {}
end

return {
  {
    'nvim-neotest/neotest',
    dependencies = {
      'nvim-neotest/nvim-nio',
      'nvim-lua/plenary.nvim',
      'antoinemadec/FixCursorHold.nvim',
    },
    ft = fts,
    config = function()
      require('neotest').setup {
        adapters = languages.neotest_adapters(),
      }

      local map = function(keys, func, desc)
        vim.keymap.set('n', keys, func, { desc = desc })
      end

      map('<leader>tn', function()
        require('neotest').run.run()
      end, '[T]est [N]earest')

      map('<leader>tf', function()
        require('neotest').run.run(vim.fn.expand '%')
      end, '[T]est [F]ile')

      map('<leader>ta', function()
        require('neotest').run.run(vim.fn.getcwd())
      end, '[T]est [A]ll')

      map('<leader>ts', function()
        require('neotest').summary.toggle()
      end, '[T]est [S]ummary')
    end,
  },
}
