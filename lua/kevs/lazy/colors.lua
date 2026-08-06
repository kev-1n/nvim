-- Temas y transparencia.
--
-- Diseño: la transparencia NO depende de cada tema — es una regla global
-- (vim.g.transparent_enabled) que un autocmd ColorScheme reaplica después
-- de CUALQUIER cambio de tema, preservando el color de texto.
--
-- Tema principal: tokyonight-storm. El resto son alternativas con
-- lazy = true: no cuestan nada al arrancar y lazy.nvim las carga solo
-- al hacer :colorscheme <tema> (o al elegirlas en el selector).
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
    -- tokyonight: TEMA PRINCIPAL, carga primero y se aplica al arrancar.
    -- Variantes: tokyonight, tokyonight-night, tokyonight-storm,
    --            tokyonight-moon, tokyonight-day (claro)
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        opts = {
            style = "storm",
        },
        config = function(_, opts)
            require("tokyonight").setup(opts)
            vim.cmd.colorscheme("tokyonight-storm")
        end,
    },

    -- rose-pine: tonos suaves y bajos en contraste.
    -- Variantes: rose-pine, rose-pine-main, rose-pine-moon,
    --            rose-pine-dawn (claro)
    {
        "rose-pine/neovim",
        name = "rose-pine",
        lazy = true,
    },

    -- gruvbox: el clásico retro de contraste cálido.
    -- Variantes: gruvbox (oscuro o claro según :set background=dark|light)
    {
        "ellisonleao/gruvbox.nvim",
        name = "gruvbox",
        lazy = true,
        opts = {},
    },

    -- catppuccin: pasteles suaves, probablemente el tema más popular hoy.
    -- Variantes: catppuccin, catppuccin-mocha (el más oscuro),
    --            catppuccin-macchiato, catppuccin-frappe,
    --            catppuccin-latte (claro)
    {
        "catppuccin/nvim",
        name = "catppuccin",
        lazy = true,
        opts = {},
    },

    -- kanagawa: inspirado en la gran ola de Hokusai, tonos japoneses.
    -- Variantes: kanagawa, kanagawa-wave (default), kanagawa-dragon
    --            (más oscuro), kanagawa-lotus (claro)
    {
        "rebelot/kanagawa.nvim",
        lazy = true,
        opts = {},
    },

    -- nightfox: familia grande de temas, muy cuidados y accesibles.
    -- Variantes: nightfox, duskfox, nordfox, terafox, carbonfox,
    --            dayfox (claro), dawnfox (claro)
    {
        "EdenEast/nightfox.nvim",
        lazy = true,
        opts = {},
    },

    -- everforest: verdes cálidos, pensado para descansar la vista.
    -- Variantes: everforest (oscuro o claro según :set background)
    {
        "neanias/everforest-nvim",
        lazy = true,
        config = function()
            -- everforest trae las itálicas apagadas por defecto;
            -- se activan para que coincida con el resto de los temas.
            require("everforest").setup({
                italics = true,
            })
        end,
    },

    -- brightburn: alternativa de alto contraste (vimscript, sin setup).
    -- Variantes: brightburn
    { "erikbackman/brightburn.vim", lazy = true },
}
