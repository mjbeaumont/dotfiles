local capabilities = require("core/lsp/capabilities")

return {
    settings = {
        basedpyright = {
            analysis = {
                typeCheckingMode = "standard",
            },
        },
    },
    capabilities = capabilities,
}
