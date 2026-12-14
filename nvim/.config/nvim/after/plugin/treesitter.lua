-- nvim-treesitter (main branch): only manages parsers; highlighting is native.
local parsers = { "c", "cpp", "lua", "make", "sql", "gitcommit", "dockerfile", "python", "bash" }
require("nvim-treesitter").install(parsers)

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
    callback = function(ev)
        -- silently skip filetypes without an installed parser
        pcall(vim.treesitter.start, ev.buf)
    end,
})

-- Textobjects
require("nvim-treesitter-textobjects").setup({
    select = { lookahead = true },
    move = { set_jumps = true },
})

local select = require("nvim-treesitter-textobjects.select")
local move = require("nvim-treesitter-textobjects.move")
local swap = require("nvim-treesitter-textobjects.swap")

for lhs, query in pairs({
    aa = "@parameter.outer",
    ia = "@parameter.inner",
    af = "@function.outer",
    ["if"] = "@function.inner",
    ac = "@class.outer",
    ic = "@class.inner",
}) do
    vim.keymap.set({ "x", "o" }, lhs, function()
        select.select_textobject(query, "textobjects")
    end)
end

local moves = {
    { move.goto_next_start, { ["]m"] = "@function.outer", ["]]"] = "@class.outer" } },
    { move.goto_next_end, { ["]M"] = "@function.outer", ["]["] = "@class.outer" } },
    { move.goto_previous_start, { ["[m"] = "@function.outer", ["[["] = "@class.outer" } },
    { move.goto_previous_end, { ["[M"] = "@function.outer", ["[]"] = "@class.outer" } },
}
for _, m in ipairs(moves) do
    for lhs, query in pairs(m[2]) do
        vim.keymap.set({ "n", "x", "o" }, lhs, function()
            m[1](query, "textobjects")
        end)
    end
end

vim.keymap.set("n", "<leader>a", function()
    swap.swap_next("@parameter.inner")
end, { desc = "Swap parameter with next" })
vim.keymap.set("n", "<leader>A", function()
    swap.swap_previous("@parameter.inner")
end, { desc = "Swap parameter with previous" })
