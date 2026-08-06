-- trouble: panel con la lista de diagnósticos (errores/warnings) del proyecto.
--
-- Atajos:
--   <leader>tt → alternar el panel de diagnósticos
--   ]t / [t    → saltar al siguiente / anterior ítem del panel
return {
    "folke/trouble.nvim",
    config = function()
        require("trouble").setup({})

        vim.keymap.set("n", "<leader>tt", function()
            require("trouble").toggle("diagnostics")
        end, { desc = "Trouble: alternar diagnósticos" })

        vim.keymap.set("n", "]t", function()
            require("trouble").next({ skip_groups = true, jump = true })
        end, { desc = "Trouble: siguiente" })

        vim.keymap.set("n", "[t", function()
            require("trouble").prev({ skip_groups = true, jump = true })
        end, { desc = "Trouble: anterior" })
    end
}
