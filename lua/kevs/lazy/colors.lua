-- Esquemas de color. El activo es rose-pine-moon con fondo transparente
-- (via ColorMyPencils); tokyonight, gruvbox y brightburn quedan instalados
-- como alternativas (:colorscheme <nombre> o :lua ColorMyPencils("nombre")).

-- Aplica un colorscheme (por defecto rose-pine-moon) y hace el fondo
-- transparente para usar el del terminal.
function ColorMyPencils(color)
	color = color or "rose-pine-moon"
	vim.cmd.colorscheme(color)

	vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
end

return {

    -- brightburn: tema alternativo de alto contraste.
    {
        "erikbackman/brightburn.vim",
    },

    -- tokyonight: tema alternativo (variante "storm", sin itálicas).
    {
        "folke/tokyonight.nvim",
        config = function()
            require("tokyonight").setup({
                style = "storm",
                transparent = true,
                terminal_colors = true,
                styles = {
                    comments = { italic = false },
                    keywords = { italic = false },
                    sidebars = "dark",
                    floats = "dark",
                },
            })
        end
    },

    -- gruvbox: tema alternativo (sin itálicas ni subrayados).
    {
        "ellisonleao/gruvbox.nvim",
        name = "gruvbox",
        config = function()
            require("gruvbox").setup({
                terminal_colors = true,
                undercurl = true,
                underline = false,
                bold = true,
                italic = {
                    strings = false,
                    emphasis = false,
                    comments = false,
                    operators = false,
                    folds = false,
                },
                strikethrough = true,
                invert_selection = false,
                invert_signs = false,
                invert_tabline = false,
                invert_intend_guides = false,
                inverse = true,
                contrast = "",
                palette_overrides = {},
                overrides = {},
                dim_inactive = false,
                transparent_mode = false,
            })
        end,
    },

    -- rose-pine: el tema principal; se aplica al arrancar.
    {
        "rose-pine/neovim",
        name = "rose-pine",
        lazy = false,
        priority = 1000,
        config = function()
            require('rose-pine').setup({
                disable_background = true,
                styles = {
                    italic = false,
                },
            })

            ColorMyPencils()
        end
    },

}
