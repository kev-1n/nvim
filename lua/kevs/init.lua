-- Punto de entrada del módulo de configuración.
-- Carga opciones, atajos y el gestor de plugins (lazy.nvim).
require("kevs.set")
require("kevs.remap")
require("kevs.lazy_init")

local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

local KevsGroup = augroup('Kevs', {})
local yank_group = augroup('HighlightYank', {})

-- Helper global: recarga un módulo Lua sin reiniciar Neovim (usa plenary).
-- Ejemplo: :lua R("kevs.remap")
function R(name)
    require("plenary.reload").reload_module(name)
end

-- Reconoce archivos .templ (plantillas de Go) como filetype "templ".
vim.filetype.add({
    extension = {
        templ = 'templ',
    }
})

-- Resalta brevemente el texto copiado (feedback visual al hacer yank).
autocmd('TextYankPost', {
    group = yank_group,
    pattern = '*',
    callback = function()
        vim.hl.on_yank({
            higroup = 'IncSearch',
            timeout = 150,
        })
    end,
})

-- Elimina espacios en blanco al final de línea al guardar,
-- preservando la posición del cursor y el scroll.
autocmd({ "BufWritePre" }, {
    group = KevsGroup,
    pattern = "*",
    callback = function()
        local view = vim.fn.winsaveview()
        vim.cmd([[%s/\s\+$//e]])
        vim.fn.winrestview(view)
    end,
})

-- Atajos de LSP: solo se activan en buffers con un servidor LSP conectado.
--   gd          → ir a la definición
--   K           → documentación flotante del símbolo
--   <leader>vws → buscar símbolo en el workspace
--   <leader>vd  → ver diagnóstico de la línea en ventana flotante
--   <leader>vca → acciones de código (code actions)
--   <leader>vrr → listar referencias
--   <leader>vrn → renombrar símbolo
--   <C-h> (ins) → ayuda de la firma de la función
--   ]d / [d     → siguiente / anterior diagnóstico
autocmd('LspAttach', {
    group = KevsGroup,
    callback = function(e)
        local opts = { buffer = e.buf }
        vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end,
            vim.tbl_extend("force", opts, { desc = "LSP: ir a definición" }))
        vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end,
            vim.tbl_extend("force", opts, { desc = "LSP: documentación" }))
        vim.keymap.set("n", "<leader>vws", function() vim.lsp.buf.workspace_symbol() end,
            vim.tbl_extend("force", opts, { desc = "LSP: símbolo en workspace" }))
        vim.keymap.set("n", "<leader>vd", function() vim.diagnostic.open_float() end,
            vim.tbl_extend("force", opts, { desc = "LSP: diagnóstico flotante" }))
        vim.keymap.set("n", "<leader>vca", function() vim.lsp.buf.code_action() end,
            vim.tbl_extend("force", opts, { desc = "LSP: code action" }))
        vim.keymap.set("n", "<leader>vrr", function() vim.lsp.buf.references() end,
            vim.tbl_extend("force", opts, { desc = "LSP: referencias" }))
        vim.keymap.set("n", "<leader>vrn", function() vim.lsp.buf.rename() end,
            vim.tbl_extend("force", opts, { desc = "LSP: renombrar" }))
        vim.keymap.set("i", "<C-h>", function() vim.lsp.buf.signature_help() end,
            vim.tbl_extend("force", opts, { desc = "LSP: ayuda de firma" }))
        vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count = 1 }) end,
            vim.tbl_extend("force", opts, { desc = "Siguiente diagnóstico" }))
        vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = -1 }) end,
            vim.tbl_extend("force", opts, { desc = "Anterior diagnóstico" }))
    end
})

-- netrw (explorador de archivos nativo): sin banner, abre en la misma ventana.
vim.g.netrw_browse_split = 0
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 25
