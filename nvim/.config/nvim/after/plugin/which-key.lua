require("which-key").setup({
    delay = 300,
    spec = {
        { "<leader>f", group = "find" },
        { "<leader>h", group = "harpoon / git hunks" },
        { "<leader>t", group = "toggle" },
        { "<leader>v", group = "view" },
        { "<leader>l", group = "lsp" },
    },
})

vim.keymap.set("n", "<leader>?", function()
    require("which-key").show({ global = false })
end, { desc = "Buffer-local keymaps" })
