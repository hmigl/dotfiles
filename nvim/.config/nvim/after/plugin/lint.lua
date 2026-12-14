local lint = require("lint")

lint.linters_by_ft = {
    c = { "cppcheck" },
    cpp = { "cppcheck" },
}

vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost" }, {
    group = vim.api.nvim_create_augroup("UserLint", { clear = true }),
    callback = function()
        lint.try_lint()
    end,
})
