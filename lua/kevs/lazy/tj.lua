-- php.nvim: mejoras para desarrollo en PHP (treesitter, utilidades).
return {
    "tjdevries/php.nvim",
    dependencies = {
        "nvim-treesitter/nvim-treesitter"
    },
    config = function()
        require("php").setup({})
    end
}
