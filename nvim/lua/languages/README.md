# Language add-ons

Each file in this directory is one self-contained language. `init.lua` loads every
name listed in `config.lua` and aggregates the pieces into the LSP, conform,
treesitter, none-ls and neotest configs.

## Toggle

Edit `lua/languages/config.lua` and add/remove the add-on name. Restart Neovim.
There is no runtime toggle; disabling an add-on also does not uninstall mason
packages (remove them with `:MasonUninstall <package>` if wanted).

## Contract

All keys are optional.

| Key | Type | Used by |
| --- | --- | --- |
| `extends` | `string[]` | Add-ons to merge before this one (e.g. `qt` extends `cpp`). |
| `parsers` | `string[]` | `nvim-treesitter` `ensure_installed`. |
| `servers` | `table<string, table>` | `vim.lsp.config()` overrides; the name is also what mason-lspconfig may enable. |
| `tools` | `string[]` | mason package names installed by `mason-tool-installer`. |
| `formatters` | `table<string, string[]>` | conform `formatters_by_ft`. |
| `formatter_defs` | `table<string, table>` | conform `formatters`. |
| `plugins` | `lazy.nvim` specs | Added to the lazy spec list only while the add-on is enabled. |
| `null_ls` | `fun(): table[]` | none-ls sources, called after none-ls is loaded. |
| `neotest` | `fun(): table` | neotest adapter, called after neotest is loaded. |
| `neotest_ft` | `string[]` | Filetypes that lazy-load neotest. |
| `on_ft` | `table<string, fun(ev)>` | Buffer-local setup on `FileType` (keymaps, jdtls attach, ...). Runs after lazy's own FileType handler. |

## Add a language

`lua/languages/rust.lua`:

```lua
return {
  parsers = { 'rust' },
  servers = { rust_analyzer = {} },
  tools = { 'rust-analyzer' },
  formatters = { rust = { 'rustfmt' } },
}
```

Then add `'rust'` to `enabled` in `config.lua` and restart.
