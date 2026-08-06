-- nvim-treesitter (rama "main", API nueva): resaltado de sintaxis e
-- indentación basados en el árbol de sintaxis real del código.
--
-- La rama main ya no usa configs.setup({...}): los parsers se instalan con
-- require("nvim-treesitter").install() y el resaltado se activa por buffer
-- con vim.treesitter.start() en un autocmd FileType.
return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            -- Parsers que se instalan automáticamente si faltan
            -- ("templ" ya está en el registro oficial de la rama main).
            require("nvim-treesitter").install({
                "vimdoc", "javascript", "typescript", "c", "cpp", "cmake",
                "lua", "rust", "jsdoc", "bash", "go", "templ",
            })

            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("KevsTreesitter", {}),
                callback = function(args)
                    -- html: el resaltado por regex funciona mejor aquí.
                    if args.match == "html" then
                        return
                    end

                    -- No activar en archivos de más de 100 KB (rendimiento).
                    local name = vim.api.nvim_buf_get_name(args.buf)
                    local ok, stats = pcall(vim.uv.fs_stat, name)
                    if ok and stats and stats.size > 100 * 1024 then
                        return
                    end

                    -- Activa resaltado e indentación si hay parser para el
                    -- filetype; si no lo hay, el pcall falla en silencio.
                    if pcall(vim.treesitter.start, args.buf) then
                        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    end
                end,
            })
        end,
    },

    -- treesitter-context: fija en la parte superior la función/clase/bloque
    -- en el que está el cursor cuando su inicio queda fuera de pantalla.
    {
        "nvim-treesitter/nvim-treesitter-context",
        dependencies = { "nvim-treesitter/nvim-treesitter" },
        config = function()
            require("treesitter-context").setup({
                enable = true,
                line_numbers = true,
                mode = "cursor",
                max_lines = 3,
            })
        end,
    },
}
