vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
    callback = function(ev)
        local opts = { buffer = ev.buf, remap = false }

        vim.keymap.set("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "LSP: Go to definition" }))
        vim.keymap.set("n", ",,", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "LSP: Hover" }))
        vim.keymap.set("n", "<leader>vws", vim.lsp.buf.workspace_symbol, vim.tbl_extend("force", opts, { desc = "LSP: Workspace symbols" }))
        vim.keymap.set("n", "<leader>vd", vim.diagnostic.open_float, vim.tbl_extend("force", opts, { desc = "LSP: Diagnostic float" }))
        vim.keymap.set("n", "]d", function()
            vim.diagnostic.jump({ count = 1 })
        end, vim.tbl_extend("force", opts, { desc = "LSP: Next diagnostic" }))
        vim.keymap.set("n", "[d", function()
            vim.diagnostic.jump({ count = -1 })
        end, vim.tbl_extend("force", opts, { desc = "LSP: Prev diagnostic" }))
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, vim.tbl_extend("force", opts, { desc = "LSP: Code action" }))
        vim.keymap.set("n", "<leader>rr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "LSP: References" }))
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "LSP: Rename" }))
    end,
})

local servers = {
    clangd = {},
    pyright = {},

    lua_ls = {
        settings = {
            Lua = {
                workspace = {
                    checkThirdParty = false,
                },
                telemetry = {
                    enable = false,
                },
            },
        },
    },
}

local capabilities = require("blink.cmp").get_lsp_capabilities()

require("mason-lspconfig").setup({
    ensure_installed = vim.tbl_keys(servers),
    automatic_enable = false, -- servers are enabled explicitly below
})

for server_name, config in pairs(servers) do
    vim.lsp.config(server_name, vim.tbl_extend("force", config, {
        capabilities = capabilities,
    }))

    vim.lsp.enable(server_name)
end
