-- zen-mode: modo sin distracciones (centra el buffer y oculta la UI).
--
-- Atajos:
--   <leader>zz → zen mode ancho 90, con números de línea
--   <leader>zZ → zen mode ancho 80, sin números (más minimalista)
return {
    "folke/zen-mode.nvim",
    config = function()
        require("zen-mode").setup({})

        vim.keymap.set("n", "<leader>zz", function()
            require("zen-mode").toggle({
                window = { width = 90 },
            })
            vim.wo.wrap = false
            vim.wo.number = true
            vim.wo.rnu = true
        end, { desc = "Zen mode (90 cols)" })

        vim.keymap.set("n", "<leader>zZ", function()
            require("zen-mode").toggle({
                window = { width = 80 },
            })
            vim.wo.wrap = false
            vim.wo.number = false
            vim.wo.rnu = false
        end, { desc = "Zen mode minimalista (80 cols)" })
    end
}
