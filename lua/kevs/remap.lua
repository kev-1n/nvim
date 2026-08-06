-- Atajos de teclado generales (los de plugins viven en cada spec de lua/kevs/lazy/).
-- Leader = espacio.
vim.g.mapleader = " "

-- <leader>pv → abrir el explorador de archivos netrw
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex, { desc = "Explorador de archivos (netrw)" })

-- J / K en modo visual → mover el bloque seleccionado abajo / arriba
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Mover selección abajo" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Mover selección arriba" })

-- <leader>tf → correr el archivo de test actual con plenary
vim.api.nvim_set_keymap("n", "<leader>tf", "<Plug>PlenaryTestFile", { noremap = false, silent = false })
-- <leader>lt → correr el archivo actual con PlenaryBustedFile
vim.keymap.set("n", "<leader>lt", function()
    vim.cmd [[ PlenaryBustedFile % ]]
end, { desc = "Plenary: test del archivo actual" })

-- J → unir líneas sin mover el cursor
vim.keymap.set("n", "J", "mzJ`z")
-- <C-d>/<C-u> → medio scroll manteniendo el cursor centrado
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
-- n/N → siguiente/anterior resultado de búsqueda, centrado
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")
-- =ap → re-indentar el párrafo sin mover el cursor
vim.keymap.set("n", "=ap", "ma=ap'a")

-- <leader>zig → reiniciar el servidor LSP
vim.keymap.set("n", "<leader>zig", "<cmd>LspRestart<cr>", { desc = "Reiniciar LSP" })

-- <leader>p (visual) → pegar sobre la selección SIN perder lo copiado
vim.keymap.set("x", "<leader>p", [["_dP]], { desc = "Pegar sin sobrescribir registro" })

-- <leader>y / <leader>Y → copiar al portapapeles del sistema
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Copiar al portapapeles" })
vim.keymap.set("n", "<leader>Y", [["+Y]], { desc = "Copiar línea al portapapeles" })

-- <leader>d → borrar sin guardar en ningún registro
vim.keymap.set({ "n", "v" }, "<leader>d", "\"_d", { desc = "Borrar al vacío" })

-- <C-c> en insert → equivalente a Esc
vim.keymap.set("i", "<C-c>", "<Esc>")

-- Q → deshabilitado (modo Ex accidental)
vim.keymap.set("n", "Q", "<nop>")

-- Integración con tmux-sessionizer (cambio rápido de proyectos/sesiones)
vim.keymap.set("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>", { desc = "tmux-sessionizer" })
vim.keymap.set("n", "<M-h>", "<cmd>silent !tmux-sessionizer -s 0 --vsplit<CR>")
vim.keymap.set("n", "<M-H>", "<cmd>silent !tmux neww tmux-sessionizer -s 0<CR>")

-- Navegación por la lista de quickfix / location list, centrada
vim.keymap.set("n", "<C-k>", "<cmd>cnext<CR>zz", { desc = "Quickfix: siguiente" })
vim.keymap.set("n", "<C-j>", "<cmd>cprev<CR>zz", { desc = "Quickfix: anterior" })
vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz", { desc = "Loclist: siguiente" })
vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz", { desc = "Loclist: anterior" })

-- <leader>s → buscar y reemplazar la palabra bajo el cursor en todo el archivo
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
    { desc = "Reemplazar palabra bajo el cursor" })

-- <leader>x → dar permisos de ejecución al archivo actual
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true, desc = "chmod +x" })

-- Snippets de manejo de errores de Go: solo en buffers de Go.
--   <leader>ee → if err != nil { return err }
--   <leader>ea → assert.NoError(err, "")
--   <leader>ef → if err != nil { log.Fatalf(...) }
--   <leader>el → if err != nil { .logger.Error(...) }
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("KevsGoSnippets", {}),
    pattern = "go",
    callback = function(e)
        local opts = { buffer = e.buf }
        vim.keymap.set("n", "<leader>ee",
            "oif err != nil {<CR>}<Esc>Oreturn err<Esc>",
            vim.tbl_extend("force", opts, { desc = "Go: if err return" }))
        vim.keymap.set("n", "<leader>ea",
            "oassert.NoError(err, \"\")<Esc>F\";a",
            vim.tbl_extend("force", opts, { desc = "Go: assert.NoError" }))
        vim.keymap.set("n", "<leader>ef",
            "oif err != nil {<CR>}<Esc>Olog.Fatalf(\"error: %s\\n\", err.Error())<Esc>jj",
            vim.tbl_extend("force", opts, { desc = "Go: if err log.Fatalf" }))
        vim.keymap.set("n", "<leader>el",
            "oif err != nil {<CR>}<Esc>O.logger.Error(\"error\", \"error\", err)<Esc>F.;i",
            vim.tbl_extend("force", opts, { desc = "Go: if err logger.Error" }))
    end,
})

-- <leader>ca → animación "make it rain" (cellular-automaton, puro ocio)
vim.keymap.set("n", "<leader>ca", function()
    require("cellular-automaton").start_animation("make_it_rain")
end, { desc = "Animación make it rain" })

-- <leader><leader> → recargar (:source) el archivo actual
vim.keymap.set("n", "<leader><leader>", function()
    vim.cmd("so")
end, { desc = "Source del archivo actual" })
