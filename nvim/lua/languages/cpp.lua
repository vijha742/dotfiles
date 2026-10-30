local function cmake_keymaps(ev)
  local set = function(keys, command, desc)
    vim.keymap.set('n', keys, '<cmd>' .. command .. '<cr>', { buffer = ev.buf, desc = desc })
  end
  set('<leader>bc', 'CMakeGenerate', 'CMake [C]onfigure')
  set('<leader>bb', 'CMakeBuild', 'CMake [B]uild')
  set('<leader>br', 'CMakeRun', 'CMake [R]un')
  set('<leader>bt', 'CMakeSelectLaunchTarget', 'CMake Select [T]arget')
  set('<leader>bx', 'CMakeClean', 'CMake Clean')
end

return {
  parsers = { 'c', 'cpp', 'cmake' },
  servers = {
    clangd = {
      init_options = { clangdFileStatus = true },
    },
  },
  -- cmake/ninja are system prerequisites; mason has no packages for them.
  tools = { 'clangd', 'clang-format' },
  formatters = {
    c = { 'clang-format' },
    cpp = { 'clang-format' },
  },
  plugins = {
    {
      'Civitasv/cmake-tools.nvim',
      ft = { 'c', 'cpp', 'cmake' },
      dependencies = { 'nvim-lua/plenary.nvim' },
      opts = {
        cmake_build_directory = 'build',
        -- clangd resolves headers through build/compile_commands.json
        cmake_generate_options = { '-DCMAKE_EXPORT_COMPILE_COMMANDS=ON' },
      },
    },
  },
  on_ft = {
    c = cmake_keymaps,
    cpp = cmake_keymaps,
    cmake = cmake_keymaps,
  },
}
