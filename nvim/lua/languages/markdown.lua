return {
  parsers = { 'markdown', 'markdown_inline' },
  tools = { 'mdformat' },
  formatters = { markdown = { 'mdformat' } },
  plugins = {
    {
      'MeanderingProgrammer/render-markdown.nvim',
      dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
      opts = {},
    },
  },
}
