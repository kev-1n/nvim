-- lualine: statusline con modo, rama git, diagnósticos, LSP y posición.
-- nvim-web-devicons agrega iconos de archivo aquí y en telescope/trouble
-- (requiere una Nerd Font en el terminal).
--
-- theme = "auto": se adapta solo al colorscheme activo, así combina
-- con el selector de temas (<leader>vc).
return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        require("lualine").setup({
            options = {
                theme = "auto",
                -- Sin fondo entre secciones: se ve bien con transparencia.
                component_separators = { left = "", right = "" },
                section_separators = { left = "", right = "" },
                globalstatus = true, -- una sola statusline para todos los splits
            },
            sections = {
                lualine_a = { "mode" },
                lualine_b = { "branch", "diff", "diagnostics" },
                lualine_c = { { "filename", path = 1 } }, -- ruta relativa
                lualine_x = { "filetype" },
                lualine_y = { "progress" },
                lualine_z = { "location" },
            },
        })
    end,
}
