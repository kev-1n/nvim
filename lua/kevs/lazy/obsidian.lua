return {
    {
        "obsidian-nvim/obsidian.nvim",
        version = "*",
        lazy = true,
        ft = "markdown",
        dependencies = {
            "nvim-lua/plenary.nvim",
        },
        opts = {
            workspaces = {
                {
                    name = "notas",
                    path = "/home/kevs/Documentos/obsd_notes", -- Cambia esto por la ruta real de tu bóveda
                },
            },
            -- Desactiva la interfaz interna de obsidian.nvim para que render-markdown.nvim haga el trabajo visual
            ui = { enable = false },

            -- Opcional: si usas snacks.picker, fzf-lua o mini.pick en lugar de telescope, cámbialo aquí
            picker = {
                name = "telescope.nvim",
            },

            -- Crea notas con IDs limpios basados en el título en lugar de timestamps aleatorios
            note_id_func = function(title)
                if title ~= nil then
                    return title:gsub(" ", "-"):gsub("[^A-Za-z0-9-]", ""):lower()
                else
                    return tostring(os.time())
                end
            end,
        },
        keys = {
            { "<leader>on", "<cmd>Obsidian new<cr>",          desc = "Nueva nota en Obsidian" },
            { "<leader>os", "<cmd>Obsidian search<cr>",       desc = "Buscar texto en notas" },
            { "<leader>oq", "<cmd>Obsidian quick_switch<cr>", desc = "Buscar nota por título" },
            { "<leader>ob", "<cmd>Obsidian backlinks<cr>",    desc = "Ver enlaces entrantes" },
            { "<leader>op", "<cmd>Obsidian paste_img<cr>",    desc = "Pegar imagen del portapapeles" },
        },
    },
    {
        "MeanderingProgrammer/render-markdown.nvim",
        ft = { "markdown" },
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "nvim-tree/nvim-web-devicons",
        },
        opts = {},
    },
}
