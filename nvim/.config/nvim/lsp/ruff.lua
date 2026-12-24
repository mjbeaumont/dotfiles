local capabilities = require("core/lsp/capabilities")

return {
    capabilities = capabilities,
    on_attach = function(client, bufnr)
        -- Leave hover to basedpyright
        client.server_capabilities.hoverProvider = false
        -- Ruff registers formatting dynamically, so the generic LspAttach keymap misses it
        vim.keymap.set("n", "<leader>f", function()
            vim.lsp.buf.format({ async = true, name = "ruff" })
        end, { buffer = bufnr, silent = true })
    end,
}
