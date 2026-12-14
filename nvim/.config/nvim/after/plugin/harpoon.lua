local harpoon = require('harpoon')

harpoon.setup()

vim.keymap.set("n", "<leader>ha", function() harpoon:list():append() end, { desc = "Harpoon: add file" })
vim.keymap.set("n", "<leader>ht", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = "Harpoon: menu" })

vim.keymap.set("n", "<A-u>", function() harpoon:list():select(1) end, { desc = "Harpoon: file 1" })
vim.keymap.set("n", "<A-i>", function() harpoon:list():select(2) end, { desc = "Harpoon: file 2" })
vim.keymap.set("n", "<A-o>", function() harpoon:list():select(3) end, { desc = "Harpoon: file 3" })
vim.keymap.set("n", "<A-p>", function() harpoon:list():select(4) end, { desc = "Harpoon: file 4" })
