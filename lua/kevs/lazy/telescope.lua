-- telescope: buscador difuso de archivos, texto y más (requiere ripgrep).
--
-- Atajos:
--   <leader>pf  → buscar archivos del proyecto
--   <C-p>       → buscar solo archivos rastreados por git
--   <leader>pws → grep de la palabra bajo el cursor
--   <leader>pWs → grep de la PALABRA (con símbolos) bajo el cursor
--   <leader>ps  → grep de un texto que se pide por prompt
--   <leader>vh  → buscar en los help tags de Neovim
return {
    "nvim-telescope/telescope.nvim",

    dependencies = {
        "nvim-lua/plenary.nvim"
    },

    config = function()
        require('telescope').setup({})

        local builtin = require('telescope.builtin')
        vim.keymap.set('n', '<leader>pf', builtin.find_files, { desc = "Telescope: archivos" })
        vim.keymap.set('n', '<C-p>', builtin.git_files, { desc = "Telescope: archivos git" })
        vim.keymap.set('n', '<leader>pws', function()
            local word = vim.fn.expand("<cword>")
            builtin.grep_string({ search = word })
        end, { desc = "Telescope: grep palabra bajo cursor" })
        vim.keymap.set('n', '<leader>pWs', function()
            local word = vim.fn.expand("<cWORD>")
            builtin.grep_string({ search = word })
        end, { desc = "Telescope: grep PALABRA bajo cursor" })
        vim.keymap.set('n', '<leader>ps', function()
            builtin.grep_string({ search = vim.fn.input("Grep > ") })
        end, { desc = "Telescope: grep texto" })
        vim.keymap.set('n', '<leader>vh', builtin.help_tags, { desc = "Telescope: ayuda de Neovim" })
    end
}
