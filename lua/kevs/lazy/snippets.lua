-- LuaSnip: motor de snippets (usado por nvim-cmp) con la colección
-- friendly-snippets precargada.
--
-- Atajos (modo insert/select):
--   <C-s>e → expandir el snippet bajo el cursor
--   <C-s>; → saltar al siguiente placeholder
--   <C-s>, → saltar al placeholder anterior
--   <C-E>  → cambiar entre opciones cuando el snippet tiene alternativas
return {
    {
        "L3MON4D3/LuaSnip",
        version = "v2.*",
        build = "make install_jsregexp",

        dependencies = { "rafamadriz/friendly-snippets" },

        config = function()
            local ls = require("luasnip")
            -- Los archivos javascript también usan snippets de jsdoc.
            ls.filetype_extend("javascript", { "jsdoc" })

            vim.keymap.set({ "i" }, "<C-s>e", function() ls.expand() end, { silent = true })

            vim.keymap.set({ "i", "s" }, "<C-s>;", function() ls.jump(1) end, { silent = true })
            vim.keymap.set({ "i", "s" }, "<C-s>,", function() ls.jump(-1) end, { silent = true })

            vim.keymap.set({ "i", "s" }, "<C-E>", function()
                if ls.choice_active() then
                    ls.change_choice(1)
                end
            end, { silent = true })
        end,
    }
}
