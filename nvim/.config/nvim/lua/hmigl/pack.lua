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
        version = "master",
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


    { src = "https://github.com/nvimtools/none-ls.nvim" },

    { src = "https://github.com/windwp/nvim-autopairs" },

    { src = "https://github.com/tpope/vim-fugitive" },
    { src = "https://github.com/lewis6991/gitsigns.nvim" },


    { src = "https://github.com/hrsh7th/cmp-nvim-lsp" },
    { src = "https://github.com/hrsh7th/cmp-path" },
    { src = "https://github.com/hrsh7th/cmp-buffer" },
    { src = "https://github.com/hrsh7th/nvim-cmp" }
}


require('mason').setup()
require('mason-lspconfig').setup()

require("rose-pine").setup()
