-- Built-in undotree (nvim 0.12+)
vim.cmd.packadd('nvim.undotree')

vim.keymap.set('n', '<leader>u', function()
    require('undotree').open()
end, { desc = 'Toggle [U]ndoTree' })
