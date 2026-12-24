require("core/lsp/config").setup()
require("core/lsp/on_attach").setup()

vim.lsp.enable("lua_ls")
vim.lsp.enable("ts_ls")
vim.lsp.enable("eslint")
vim.lsp.enable("oxlint")
vim.lsp.enable("oxfmt")
vim.lsp.enable("jsonls")
vim.lsp.enable("yamlls")
vim.lsp.enable("basedpyright")
vim.lsp.enable("ruff")

