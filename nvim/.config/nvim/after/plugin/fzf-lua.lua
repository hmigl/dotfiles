local fzf = require("fzf-lua")

fzf.setup({
    keymap = {
        fzf = {
            ["alt-p"] = "toggle-preview",
        },
    },
})

vim.keymap.set("n", "<leader>ff", fzf.files, { desc = "[F]ind [F]iles" })
vim.keymap.set("n", "<leader>fg", fzf.git_files, { desc = "[F]ind [G]it files" })
vim.keymap.set("n", "<leader>fb", fzf.buffers, { desc = "[F]ind existing [B]uffers" })
vim.keymap.set("n", "<leader>fw", fzf.grep_cword, { desc = "[F]ind current [W]ord" })
vim.keymap.set("n", "<leader>fa", fzf.live_grep, { desc = "[F]ind [A]ny word" })
vim.keymap.set("n", "<leader>fk", fzf.keymaps, { desc = "[F]ind [K]eymaps" })
