-- codecompanion: asistente de IA dentro de Neovim (chat, acciones inline,
-- refactors). Configurado con Gemini; la API key se lee de la variable de
-- entorno GEMINI_API_KEY (nunca se escribe la llave aquí).
--
-- Atajos:
--   <leader>a  → menú de acciones (explicar, refactorizar, etc.)
--   <leader>c  → mostrar/ocultar el chat
--   ga (visual)→ enviar la selección al chat
return {
  "olimorris/codecompanion.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    "hrsh7th/nvim-cmp",
    "nvim-telescope/telescope.nvim",
  },
  config = function()
    require("codecompanion").setup({
      -- Gemini como motor para todas las estrategias.
      strategies = {
        chat = { adapter = "gemini" },
        inline = { adapter = "gemini" },
        agent = { adapter = "gemini" },
      },

      adapters = {
        gemini = function()
          return require("codecompanion.adapters").extend("gemini", {
            env = {
              -- Nombre de la variable de entorno con la llave.
              api_key = "GEMINI_API_KEY",
            },
          })
        end,
      },
    })

    vim.keymap.set({ "n", "v" }, "<Leader>a", "<cmd>CodeCompanionActions<cr>",
      { noremap = true, silent = true, desc = "CodeCompanion: acciones" })

    vim.keymap.set({ "n", "v" }, "<Leader>c", "<cmd>CodeCompanionChat Toggle<cr>",
      { noremap = true, silent = true, desc = "CodeCompanion: alternar chat" })

    vim.keymap.set("v", "ga", "<cmd>CodeCompanionChat Add<cr>",
      { noremap = true, silent = true, desc = "CodeCompanion: añadir selección al chat" })
  end,
}
