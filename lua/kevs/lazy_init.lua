-- Bootstrap de lazy.nvim (gestor de plugins): lo clona si no existe
-- y carga todos los specs de lua/kevs/lazy/*.lua
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- última versión estable
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    spec = "kevs.lazy",
    change_detection = { notify = false },
    rocks = {
        enabled = false,
    },
})

-- Aplica el tema por defecto (se elige en lua/kevs/lazy/colors.lua con
-- vim.g.tema_por_defecto). A esta altura todos los temas ya cargaron.
local ok = pcall(vim.cmd.colorscheme, vim.g.tema_por_defecto or "default")
if not ok then
    vim.notify(
        "Tema '" .. tostring(vim.g.tema_por_defecto) .. "' no encontrado — revisa vim.g.tema_por_defecto en colors.lua",
        vim.log.levels.WARN
    )
end
