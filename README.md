# Configuración de Neovim de kevs

Basada originalmente en la configuración de ThePrimeagen, adaptada y documentada.

## Requisitos

- Neovim 0.11+ (probada con 0.12)
- [ripgrep](https://github.com/BurntSushi/ripgrep) (para telescope)
- `git`, `make` y un compilador C (para LuaSnip y los parsers de treesitter)

## Estructura

```
init.lua                  → punto de entrada, carga lua/kevs/
lua/kevs/set.lua          → opciones del editor
lua/kevs/remap.lua        → atajos de teclado generales (leader = espacio)
lua/kevs/init.lua         → autocmds (LSP, yank highlight, limpieza de espacios)
lua/kevs/lazy_init.lua    → bootstrap de lazy.nvim
lua/kevs/lazy/*.lua       → un archivo por plugin, cada uno documenta
                            su función y sus atajos
```

## Plugins principales

| Plugin | Función | Atajo clave |
|---|---|---|
| telescope | buscador difuso | `<leader>pf`, `<C-p>` |
| nvim-lspconfig + mason | LSP (clangd, lua_ls, gopls, rust_analyzer, vtsls, tailwind) | `gd`, `K`, `<leader>vca` |
| nvim-cmp + LuaSnip | autocompletado y snippets | `<C-y>` confirma |
| conform | formateo al guardar | `<leader>f` |
| nvim-treesitter (main) | resaltado e indentación | — |
| nvim-dap + dap-ui | depuración (Go con delve) | `<F8>`, `<leader>b` |
| neotest | correr/depurar tests de Go | `<leader>tr` |
| trouble | panel de diagnósticos | `<leader>tt` |
| fugitive | git | `<leader>gs` |
| undotree | historial de deshacer | `<leader>u` |
| zen-mode | modo sin distracciones | `<leader>zz` |
| codecompanion | IA (Gemini, requiere `GEMINI_API_KEY`) | `<leader>a`, `<leader>c` |
| 99 | generación de código con agentes | `<leader>9v` |

El tema activo es **rose-pine-moon** con fondo transparente
(tokyonight, gruvbox y brightburn instalados como alternativas).
