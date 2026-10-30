-- Qt 6 tools ship with the system Qt install, not mason. Each piece is only
-- registered when its binary exists so this add-on is harmless without Qt.
return {
  extends = { 'cpp' },
  parsers = { 'qmljs' },
  servers = (function()
    if vim.fn.executable 'qmlls' == 1 then
      return { qmlls = {} }
    end
    if vim.fn.executable 'qmlls6' == 1 then
      return { qmlls = { cmd = { 'qmlls6' } } }
    end
    return {}
  end)(),
  formatters = vim.fn.executable 'qmlformat' == 1 and { qml = { 'qmlformat' } } or {},
  on_ft = {
    qml = function(ev)
      local runner
      if vim.fn.executable 'qml' == 1 then
        runner = 'qml'
      elseif vim.fn.executable 'qmlscene' == 1 then
        runner = 'qmlscene'
      else
        return
      end
      vim.keymap.set('n', '<leader>br', function()
        vim.cmd('!' .. runner .. ' ' .. vim.fn.shellescape(vim.api.nvim_buf_get_name(ev.buf)))
      end, { buffer = ev.buf, desc = 'Run QML file' })
    end,
  },
}
