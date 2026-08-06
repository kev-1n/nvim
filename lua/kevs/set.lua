-- Opciones generales del editor.

vim.opt.guicursor = "" -- cursor en bloque en todos los modos

vim.opt.nu = true             -- número de línea absoluto en la línea actual
vim.opt.relativenumber = true -- números relativos en el resto

-- Indentación: 4 espacios, nunca tabs.
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.opt.wrap = false -- no partir líneas largas visualmente

-- Sin swap ni backup; el historial de deshacer persiste entre sesiones
-- en el directorio por defecto de Neovim (stdpath("state")/undo).
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undofile = true

-- Búsqueda: sin resaltado permanente, pero incremental mientras escribes.
vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.cursorline = true    -- resaltado sutil de la línea actual

vim.opt.scrolloff = 8        -- mantener 8 líneas de margen al hacer scroll
vim.opt.signcolumn = "yes"   -- columna de signos siempre visible (evita saltos)
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50      -- respuesta rápida de eventos (CursorHold, etc.)

vim.opt.colorcolumn = "80"   -- guía visual en la columna 80
