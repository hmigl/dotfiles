vim.pack.add {
    { src = 'https://github.com/neovim/nvim-lspconfig' },
    { src = 'https://github.com/mason-org/mason.nvim' },
    { src = 'https://github.com/mason-org/mason-lspconfig.nvim' },
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    {
        src = "https://github.com/ThePrimeagen/harpoon",
        version = "harpoon2",
    },
    {
        src = "https://github.com/nvim-treesitter/nvim-treesitter",
        version = "main",
    },
    {
        src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
        version = "main",
    },
    {
        src = "https://github.com/rose-pine/neovim",
        name = "rose-pine",
    },

    { src = "https://github.com/nvim-telescope/telescope.nvim" },

    {
      src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
      build = "make",
    },


    { src = "https://github.com/stevearc/conform.nvim" },
    { src = "https://github.com/mfussenegger/nvim-lint" },

    { src = "https://github.com/windwp/nvim-autopairs" },

    { src = "https://github.com/tpope/vim-fugitive" },
    { src = "https://github.com/lewis6991/gitsigns.nvim" },


    {
        src = "https://github.com/saghen/blink.cmp",
        version = vim.version.range("1.*"),
    },
}


require('mason').setup()
require('mason-lspconfig').setup()

require("rose-pine").setup()
