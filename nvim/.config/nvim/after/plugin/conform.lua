require("conform").setup({
    formatters_by_ft = {
        c = { "clang-format" },
        cpp = { "clang-format" },
        python = { "black" },
    },
    formatters = {
        ["clang-format"] = { prepend_args = { "--style=Google" } },
    },
    format_on_save = {
        timeout_ms = 1000,
        lsp_format = "fallback",
    },
})

vim.keymap.set("n", "<leader>lf", function()
    require("conform").format({ lsp_format = "fallback" })
end, { desc = "[L]sp [F]ormat" })
