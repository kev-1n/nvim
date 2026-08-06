-- Temas y transparencia.
--
-- ┌────────────────────────────────────────────────────────────────────┐
-- │ TEMA POR DEFECTO: cambia SOLO esta línea y reinicia.               │
-- │ Vale cualquier variante: "tokyonight-storm", "kanagawa-dragon",    │
-- │ "carbonfox", "gruvbox", "rose-pine-moon", "catppuccin-mocha"...    │
-- └────────────────────────────────────────────────────────────────────┘
vim.g.tema_por_defecto = "nightfox"
-- (Se aplica en lazy_init.lua, justo después de cargar los plugins.)
--
-- Diseño:
-- * Todos los temas son lazy = true: cero costo al arrancar. El tema
--   por defecto lo carga lazy.nvim automáticamente cuando lazy_init.lua
--   pide su colorscheme. Y como un tema sin cargar no aparece en la
--   lista del selector, <leader>vc carga todos los temas justo antes
--   de abrir el selector (ver lista temas_plugins abajo).
-- * Ningún spec llama a vim.cmd.colorscheme: la activación está
--   centralizada en lazy_init.lua con vim.g.tema_por_defecto.
-- * La transparencia NO depende de cada tema — es una regla global
--   (vim.g.transparent_enabled) que un autocmd ColorScheme reaplica
--   tras CUALQUIER cambio de tema, preservando el color de texto.
--   Por eso las opciones "transparent" de cada tema están comentadas.
-- * Cada tema trae sus opciones más útiles COMENTADAS, listas para
--   descomentar. La lista completa está en el README de cada plugin.
--
-- Nota: gruvbox y everforest no tienen "variantes" con nombre propio —
-- cambian entre oscuro y claro según la opción global :set background
-- (vim.o.background = "dark" | "light").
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

-- Nombres (para lazy.nvim) de los plugins de temas. Si agregas un tema
-- nuevo, súmalo aquí para que aparezca en el selector.
local temas_plugins = {
    "tokyonight.nvim", "rose-pine", "gruvbox", "catppuccin",
    "kanagawa.nvim", "nightfox.nvim", "everforest-nvim", "brightburn.vim",
}

vim.keymap.set("n", "<leader>vc", function()
    -- Carga todos los temas (solo la primera vez tiene efecto) para que
    -- el selector pueda listarlos: un tema sin cargar no aparece.
    pcall(function()
        require("lazy").load({ plugins = temas_plugins })
    end)
    require("telescope.builtin").colorscheme({ enable_preview = true })
end, { desc = "Selector de temas" })

return {
    -- tokyonight
    -- Variantes: tokyonight, tokyonight-night, tokyonight-storm,
    --            tokyonight-moon, tokyonight-day (claro)
    {
        "folke/tokyonight.nvim",
        lazy = true,
        opts = {
            style = "storm",              -- variante al usar :colorscheme tokyonight
            -- light_style = "day",       -- variante si background=light
            -- transparent = false,       -- no hace falta: transparencia global
            -- terminal_colors = true,    -- colorea también :terminal
            -- dim_inactive = false,      -- atenúa las ventanas inactivas
            -- lualine_bold = true,       -- sección de modo en negrita en lualine
            -- styles = {
            --     comments = { italic = true },
            --     keywords = { italic = true },
            --     functions = {},        -- ej: { bold = true }
            --     variables = {},
            --     sidebars = "dark",     -- fondo de paneles: "dark"|"transparent"|"normal"
            --     floats = "dark",       -- fondo de flotantes
            -- },
        },
    },

    -- rose-pine: tonos suaves y bajos en contraste.
    -- Variantes: rose-pine, rose-pine-main, rose-pine-moon,
    --            rose-pine-dawn (claro)
    {
        "rose-pine/neovim",
        name = "rose-pine",
        lazy = true,
        opts = {
            -- variant = "auto",             -- "auto"|"main"|"moon"|"dawn" al usar :colorscheme rose-pine
            -- dark_variant = "main",        -- cuál usar cuando background=dark
            -- dim_inactive_windows = false, -- atenúa las ventanas inactivas
            -- styles = {
            --     bold = true,
            --     italic = true,
            --     transparency = false,     -- no hace falta: transparencia global
            -- },
        },
    },

    -- gruvbox: el clásico retro de contraste cálido.
    -- Oscuro o claro según :set background (no tiene variantes con nombre).
    {
        "ellisonleao/gruvbox.nvim",
        name = "gruvbox",
        lazy = true,
        opts = {
            -- contrast = "",             -- ""|"hard"|"soft" (intensidad del fondo)
            -- bold = true,
            -- italic = {
            --     strings = true,
            --     comments = true,
            --     operators = false,
            --     folds = true,
            -- },
            -- terminal_colors = true,    -- colorea también :terminal
            -- dim_inactive = false,      -- atenúa las ventanas inactivas
            -- transparent_mode = false,  -- no hace falta: transparencia global
        },
    },

    -- catppuccin: pasteles suaves, probablemente el tema más popular hoy.
    -- Variantes: catppuccin, catppuccin-mocha (el más oscuro),
    --            catppuccin-macchiato, catppuccin-frappe,
    --            catppuccin-latte (claro)
    {
        "catppuccin/nvim",
        name = "catppuccin",
        lazy = true,
        opts = {
            -- flavour = "mocha",         -- variante al usar :colorscheme catppuccin
            -- background = {             -- variante según :set background
            --     light = "latte",
            --     dark = "mocha",
            -- },
            -- transparent_background = false, -- no hace falta: transparencia global
            -- dim_inactive = { enabled = false },
            -- no_italic = false,         -- true = matar todas las itálicas
            -- no_bold = false,
            -- styles = {
            --     comments = { "italic" },
            --     keywords = {},         -- ej: { "italic", "bold" }
            -- },
        },
    },

    -- kanagawa: inspirado en la gran ola de Hokusai, tonos japoneses.
    -- Variantes: kanagawa, kanagawa-wave (default), kanagawa-dragon
    --            (más oscuro), kanagawa-lotus (claro)
    {
        "rebelot/kanagawa.nvim",
        lazy = true,
        opts = {
            theme = "wave",               -- variante al usar :colorscheme kanagawa
            -- background = {             -- variante según :set background
            --     dark = "wave",         -- o "dragon"
            --     light = "lotus",
            -- },
            -- transparent = false,       -- no hace falta: transparencia global
            -- dimInactive = false,       -- atenúa las ventanas inactivas
            -- commentStyle = { italic = true },
            -- keywordStyle = { italic = true },
            -- statementStyle = { bold = true },
        },
    },

    -- nightfox: familia grande de temas, muy cuidados y accesibles.
    -- Variantes: nightfox, duskfox, nordfox, terafox, carbonfox,
    --            dayfox (claro), dawnfox (claro)
    {
        "EdenEast/nightfox.nvim",
        lazy = true,
        opts = {
            -- options = {
            --     terminal_colors = true,
            --     dim_inactive = false,  -- atenúa las ventanas inactivas
            --     transparent = false,   -- no hace falta: transparencia global
            --     styles = {             -- valores tipo string: "NONE", "italic", "bold", "italic,bold"
            --         comments = "italic",
            --         keywords = "NONE",
            --         functions = "NONE",
            --     },
            -- },
        },
    },

    -- everforest: verdes cálidos, pensado para descansar la vista.
    -- Oscuro o claro según :set background (no tiene variantes con nombre).
    {
        "neanias/everforest-nvim",
        lazy = true,
        config = function()
            -- config (y no opts) porque el módulo se llama "everforest" y
            -- lazy no lo deduce del nombre del repo "everforest-nvim".
            require("everforest").setup({
                italics = true,            -- everforest las trae apagadas por defecto
                -- background = "medium",  -- "soft"|"medium"|"hard" (intensidad del fondo)
                -- disable_italic_comments = false,
                -- ui_contrast = "low",    -- "low"|"high" (contraste de la UI)
                -- dim_inactive_windows = false,
                -- transparent_background_level = 0, -- no hace falta: transparencia global
            })
        end,
    },

    -- brightburn: alternativa de alto contraste (vimscript, sin opciones).
    { "erikbackman/brightburn.vim", lazy = true },
}
