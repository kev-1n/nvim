-- undotree: visualiza el árbol de deshacer (todas las ramas de cambios,
-- no solo la lineal) y permite volver a cualquier estado.
--
-- Atajos:
--   <leader>u → alternar el panel de undotree
return {
    "mbbill/undotree",

    config = function()
        vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle, { desc = "Alternar undotree" })
    end
}
