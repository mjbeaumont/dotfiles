return {
    -- Live preview in the browser
    {
        "iamcco/markdown-preview.nvim",
        cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
        ft = { "markdown" },
        build = function()
            vim.fn["mkdp#util#install"]()
        end,
        init = function()
            vim.g.mkdp_auto_close = 0 -- keep the preview tab open after closing the buffer
            vim.g.mkdp_refresh_slow = 0 -- update as you type
        end,
        keys = {
            { "<Leader>mp", "<cmd>MarkdownPreviewToggle<cr>", desc = "Toggle Markdown Preview" },
        },
    },

    -- In-buffer rendering
    {
        "MeanderingProgrammer/render-markdown.nvim",
        ft = { "markdown" },
        dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
        opts = {
            heading = {
                sign = false,
                icons = {
                    "• ",
                    "•• ",
                    "••• ",
                    "•••• ",
                    "••••• ",
                    "•••••• ",
                },
            },
            code = {
                left_pad = 2,
                right_pad = 2,
                width = "block",
            },
        },
    },
}
