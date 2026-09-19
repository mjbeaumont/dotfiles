local api = vim.api

local general = api.nvim_create_augroup("_general_settings", { clear = true })

-- highlight on yank
api.nvim_create_autocmd("TextYankPost", {
    group = general,
    callback = function()
        vim.highlight.on_yank({ higroup = "Visual", timeout = 200 })
    end,
})

-- disable folding
local nofold = api.nvim_create_augroup("nofold_files", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
    group = nofold,
    pattern = { "json", "jsonc", "yaml", "yml" },
    callback = function()
        -- Disable folding completely
        vim.opt_local.foldenable = false
        vim.opt_local.foldmethod = "manual"
        vim.opt_local.foldexpr = "0"
    end,
})

-- yaml indent settings
vim.api.nvim_create_autocmd("FileType", {
    group = general,
    pattern = { "yaml", "yml" },
    callback = function()
        vim.opt_local.tabstop = 2
        vim.opt_local.softtabstop = 2
        vim.opt_local.shiftwidth = 2
        vim.opt_local.expandtab = true
    end,
})

-- markdown soft wrap; showbreak marks continuation lines so a wrap is
-- distinguishable from a real newline
vim.api.nvim_create_autocmd("FileType", {
    group = general,
    pattern = { "markdown" },
    callback = function()
        vim.opt_local.wrap = true
        vim.opt_local.linebreak = true
        vim.opt_local.breakindent = true
        vim.opt_local.showbreak = "↳ "
        -- list:-1 hangs wrapped list items under the text; sbr puts showbreak
        -- in the left margin, ahead of that indent
        vim.opt_local.breakindentopt = "list:-1,sbr"
        -- default formatlistpat only matches numbered lists, so list:-1 needs
        -- the dash/star/plus bullets added for markdown
        vim.opt_local.formatlistpat = [[^\s*\d\+[\]:.)}\t ]\s*\|^\s*[-*+]\s\+]]
    end,
})
