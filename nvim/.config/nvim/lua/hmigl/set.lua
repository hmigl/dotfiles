vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true

vim.opt.swapfile = false
vim.opt.undofile = true
local undodir = vim.fn.stdpath("data") .. "/undodir"
vim.fn.mkdir(undodir, "p")
vim.opt.undodir = undodir

vim.opt.ls = 3
vim.opt.wbr = "%=%m %f"

vim.api.nvim_create_autocmd({ 'BufRead', 'BufNewFile' }, {
    pattern = '*.h',
    command = 'setfiletype c',
})

vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣', eol = '↴' }

vim.opt.list = true

vim.api.nvim_create_autocmd('TextYankPost', {
    group = vim.api.nvim_create_augroup('YankHighlight', { clear = true }),
    callback = function()
        vim.hl.on_yank()
    end,
})

vim.diagnostic.config({
    virtual_text = true,
    severity_sort = true,
})
