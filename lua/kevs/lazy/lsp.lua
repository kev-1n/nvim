-- LSP + autocompletado.
--   nvim-lspconfig    → configuraciones base de cada servidor
--   mason / mason-lspconfig (v2) → instala servidores y los activa
--                       automáticamente vía vim.lsp.enable()
--   nvim-cmp + LuaSnip → menú de autocompletado y snippets
--   fidget            → muestra el progreso del LSP abajo a la derecha
--
-- Los overrides por servidor se declaran con vim.lsp.config() (API de
-- Neovim 0.11+); mason-lspconfig v2 ya no acepta la opción "handlers".
--
-- Atajos de autocompletado (modo insert):
--   <C-p> / <C-n> → ítem anterior / siguiente
--   <C-y>         → confirmar selección
--   <C-Space>     → abrir el menú manualmente
-- Los atajos de LSP (gd, K, <leader>vca, ...) están en el autocmd
-- LspAttach de lua/kevs/init.lua.
return {
    "neovim/nvim-lspconfig",
    dependencies = {
        "stevearc/conform.nvim",
        "mason-org/mason.nvim",
        "mason-org/mason-lspconfig.nvim",
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/nvim-cmp",
        "L3MON4D3/LuaSnip",
        "saadparwaiz1/cmp_luasnip",
        "j-hui/fidget.nvim",
    },

    config = function()
        local cmp = require('cmp')
        local cmp_lsp = require("cmp_nvim_lsp")
        local capabilities = vim.tbl_deep_extend(
            "force",
            {},
            vim.lsp.protocol.make_client_capabilities(),
            cmp_lsp.default_capabilities())

        require("fidget").setup({})

        -- Capacidades de nvim-cmp para todos los servidores.
        vim.lsp.config('*', {
            capabilities = capabilities,
        })

        -- clangd (C/C++): índice en segundo plano, clang-tidy e includes IWYU.
        vim.lsp.config('clangd', {
            cmd = {
                "clangd",
                "--background-index",
                "--clang-tidy",
                "--header-insertion=iwyu",
                "--completion-style=detailed",
                "--function-arg-placeholders",
                "--fallback-style=llvm",
            },
            init_options = {
                usePlaceholders = true,
                completeUnimported = true,
                clangdFileStatus = true,
            },
        })

        -- lua_ls: reconoce el global `vim` y la runtime de Neovim.
        vim.lsp.config('lua_ls', {
            settings = {
                Lua = {
                    runtime = {
                        version = 'LuaJIT',
                    },
                    diagnostics = {
                        globals = { 'vim' },
                    },
                    workspace = {
                        library = vim.api.nvim_get_runtime_file("", true),
                        checkThirdParty = false,
                    },
                    format = {
                        enable = true,
                        defaultConfig = {
                            indent_style = "space",
                            indent_size = "2",
                        }
                    },
                }
            }
        })

        -- zls (Zig): inlay hints y snippets; formateo automático desactivado.
        vim.lsp.config('zls', {
            settings = {
                zls = {
                    enable_inlay_hints = true,
                    enable_snippets = true,
                    warn_style = true,
                },
            },
        })
        vim.g.zig_fmt_parse_errors = 0
        vim.g.zig_fmt_autosave = 0

        -- tailwindcss: limitado a filetypes de frontend.
        vim.lsp.config('tailwindcss', {
            filetypes = { "html", "css", "scss", "javascript", "javascriptreact", "typescript", "typescriptreact", "vue", "svelte", "heex" },
        })

        require("mason").setup()
        require("mason-lspconfig").setup({
            -- mason-lspconfig v2 activa solo los servidores instalados
            -- (automatic_enable) usando las configs de vim.lsp.config de arriba.
            ensure_installed = {
                "clangd",
                "lua_ls",
                "rust_analyzer",
                "gopls",
                "vtsls",
                "tailwindcss",
            },
        })

        local cmp_select = { behavior = cmp.SelectBehavior.Select }

        cmp.setup({
            snippet = {
                expand = function(args)
                    require('luasnip').lsp_expand(args.body)
                end,
            },
            mapping = cmp.mapping.preset.insert({
                ['<C-p>'] = cmp.mapping.select_prev_item(cmp_select),
                ['<C-n>'] = cmp.mapping.select_next_item(cmp_select),
                ['<C-y>'] = cmp.mapping.confirm({ select = true }),
                ["<C-Space>"] = cmp.mapping.complete(),
            }),
            -- Bordes en el menú y la documentación, a juego con los
            -- flotantes de diagnóstico.
            window = {
                completion = cmp.config.window.bordered(),
                documentation = cmp.config.window.bordered(),
            },
            sources = cmp.config.sources({
                { name = 'nvim_lsp' },
                { name = 'luasnip' },
            }, {
                { name = 'buffer' },
            })
        })

        -- Diagnósticos: texto inline (Neovim 0.11+ lo trae apagado por
        -- defecto), iconos en la columna de signos y ventana flotante
        -- con borde redondeado (<leader>vd).
        vim.diagnostic.config({
            virtual_text = true,
            signs = {
                text = {
                    [vim.diagnostic.severity.ERROR] = "",
                    [vim.diagnostic.severity.WARN] = "",
                    [vim.diagnostic.severity.HINT] = "",
                    [vim.diagnostic.severity.INFO] = "",
                },
            },
            float = {
                focusable = false,
                style = "minimal",
                border = "rounded",
                source = "always",
                header = "",
                prefix = "",
            },
        })
    end
}
