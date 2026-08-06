-- Temas y transparencia.
--
-- Diseño: la transparencia NO depende de cada tema — es una regla global
-- (vim.g.transparent_enabled) que un autocmd ColorScheme reaplica después
-- de CUALQUIER cambio de tema, preservando el color de texto.
--
-- Tema principal: rose-pine-moon. Alternativas (tokyonight, gruvbox,
-- brightburn) con lazy = true: no cuestan nada al arrancar y lazy.nvim
-- las carga solo al hacer :colorscheme <tema>.
--
-- Atajos:
--   <leader>vc → selector de temas con preview en vivo (telescope)
--   <leader>zt → alternar transparencia

-- Un único interruptor de transparencia para todos los temas.
vim.g.transparent_enabled = true

-- Quita el fondo de un grupo SIN perder el color de texto.
local function clear_bg(group)
    local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
    hl.bg = nil
    hl.ctermbg = nil
    vim.api.nvim_set_hl(0, group, hl)
end

-- Corre después de cualquier :colorscheme → la transparencia sobrevive
-- a los cambios de tema, vengan de donde vengan.
vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("KevsTransparency", {}),
    callback = function()
        if not vim.g.transparent_enabled then return end
        for _, group in ipairs({
            "Normal", "NormalNC", "NormalFloat", "SignColumn", "EndOfBuffer",
        }) do
            clear_bg(group)
        end
    end,
})

vim.keymap.set("n", "<leader>zt", function()
    vim.g.transparent_enabled = not vim.g.transparent_enabled
    vim.cmd.colorscheme(vim.g.colors_name) -- reaplica el tema actual
end, { desc = "Alternar transparencia" })

vim.keymap.set("n", "<leader>vc", function()
    require("telescope.builtin").colorscheme({ enable_preview = true })
end, { desc = "Selector de temas" })

return {
    -- rose-pine: tema principal, carga primero y se aplica al arrancar.
    -- (Sin disable_background: la transparencia la maneja el autocmd.)
    {
        "rose-pine/neovim",
        name = "rose-pine",
        lazy = false,
        priority = 1000,
        opts = { styles = { italic = false } },
        config = function(_, opts)
            require("rose-pine").setup(opts)
            vim.cmd.colorscheme("rose-pine-moon")
        end,
    },

    -- tokyonight: alternativa (variante "storm", sin itálicas).
    {
        "folke/tokyonight.nvim",
        lazy = true,
        opts = {
            style = "storm",
            styles = {
                comments = { italic = false },
                keywords = { italic = false },
            },
        },
    },

    -- gruvbox: alternativa (sin itálicas).
    {
        "ellisonleao/gruvbox.nvim",
        name = "gruvbox",
        lazy = true,
        opts = {
            italic = {
                strings = false,
                emphasis = false,
                comments = false,
                operators = false,
                folds = false,
            },
        },
    },

    -- brightburn: alternativa de alto contraste (vimscript, sin setup).
    { "erikbackman/brightburn.vim", lazy = true },
}
