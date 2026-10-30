-- Java uses nvim-jdtls for its own attach (see on_ft below); jdtls is therefore
-- deliberately absent from `servers` so mason-lspconfig does not enable it.
local function java_binary()
  local home = vim.env.JAVA_HOME
  if home and vim.fn.executable(home .. '/bin/java') == 1 then
    return home .. '/bin/java'
  end
  local exe = vim.fn.exepath 'java'
  if exe ~= '' then
    return exe
  end
  return '/usr/lib/jvm/java-21-openjdk-amd64/bin/java'
end

local function attach(ev)
  -- only run on real files
  local bufname = vim.api.nvim_buf_get_name(ev.buf)
  if bufname == '' or not vim.startswith(vim.uri_from_bufnr(ev.buf), 'file://') then
    return
  end

  local launcher_path = vim.fn.glob(vim.fn.stdpath 'data' .. '/mason/packages/jdtls/plugins/org.eclipse.equinox.launcher_*.jar')
  if launcher_path == '' then
    vim.notify('nvim-jdtls: launcher jar not found.', vim.log.levels.ERROR)
    return
  end

  local lombok_path = vim.fn.stdpath 'data' .. '/mason/packages/jdtls/lombok.jar'

  local root = require('jdtls.setup').find_root { '.git', 'mvnw', 'gradlew', 'pom.xml' }
  local project_name = vim.fn.fnamemodify(root or vim.fn.getcwd(), ':p:h:t')
  local workspace_dir = vim.fn.stdpath 'data' .. '/jdtls-workspaces/' .. project_name

  local cmd = {
    java_binary(),
    '-Declipse.application=org.eclipse.jdt.ls.core.id1',
    '-Dosgi.bundles.defaultStartLevel=4',
    '-Declipse.product=org.eclipse.jdt.ls.core.product',
    '-Dlog.protocol=true',
    '-Dlog.level=ALL',
  }
  if vim.fn.filereadable(lombok_path) == 1 then
    vim.list_extend(cmd, { '-javaagent:' .. lombok_path })
  end
  vim.list_extend(cmd, {
    '-Xmx1g',
    '--add-modules=ALL-SYSTEM',
    '--add-opens',
    'java.base/java.util=ALL-UNNAMED',
    '--add-opens',
    'java.base/java.lang=ALL-UNNAMED',
    '-jar',
    launcher_path,
    '-configuration',
    vim.fn.stdpath 'data' .. '/mason/packages/jdtls/config_linux',
    '-data',
    workspace_dir,
  })

  local config = {
    cmd = cmd,
    root_dir = root or vim.fn.getcwd(),
    settings = { java = {} },
  }

  local client_id = require('jdtls').start_or_attach(config)
  if client_id == nil then
    vim.notify('[jdtls] start_or_attach returned nil — check lsp.log', vim.log.levels.WARN)
  else
    vim.notify('[jdtls] attached, client_id=' .. tostring(client_id), vim.log.levels.INFO)
  end
end

return {
  parsers = { 'java' },
  tools = { 'jdtls', 'google-java-format', 'checkstyle' },
  formatters = { java = { 'google-java-format' } },
  formatter_defs = {
    ['google-java-format'] = {
      command = 'google-java-format',
      args = { '--aosp', '-' },
      stdin = true,
    },
  },
  plugins = {
    {
      'mfussenegger/nvim-jdtls',
      -- ft trigger ensures lazy.nvim loads this plugin before the FileType
      -- dispatcher in languages/init.lua runs the attach handler.
      ft = 'java',
    },
    { 'rcasia/neotest-java', ft = 'java' },
  },
  null_ls = function()
    local checkstyle = vim.fn.stdpath 'data' .. '/mason/packages/checkstyle/checkstyle'
    local config = vim.fn.expand '~/dotfiles/config/google_checks.xml'
    if vim.fn.executable(checkstyle) == 0 or vim.fn.filereadable(config) == 0 then
      return {}
    end
    return {
      require('null-ls').builtins.diagnostics.checkstyle.with {
        command = checkstyle,
        extra_args = { '-c', config },
      },
    }
  end,
  neotest = function()
    return require 'neotest-java' {
      junit_jar = nil, -- Uses JDTLS for test detection
      ignore_patterns = { '*/target/*' },
    }
  end,
  neotest_ft = { 'java' },
  on_ft = {
    java = function(ev)
      vim.keymap.set('n', '<leader>r', ':!./mvnw compile<CR>', {
        buffer = ev.buf,
        desc = '[R]un: compile the spring-boot project',
      })
      attach(ev)
    end,
  },
}
