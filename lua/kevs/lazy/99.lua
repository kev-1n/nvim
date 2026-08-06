-- 99: generación de código con agentes de IA (opencode/claude code) desde
-- el buffer, usando la selección visual como contexto.
--
-- Atajos:
--   <leader>9v (visual) → generar/editar a partir de la selección
--   <leader>9x          → cancelar todas las peticiones en curso
--   <leader>9s          → buscar con 99
return {
	"ThePrimeagen/99",
	config = function()
		local _99 = require("99")

		-- Log a archivo solo para depurar problemas del plugin.
		local cwd = vim.uv.cwd()
		local basename = vim.fs.basename(cwd)
		_99.setup({
			-- provider = _99.Providers.ClaudeCodeProvider,  -- default: OpenCodeProvider
			logger = {
				level = _99.DEBUG,
				path = "/tmp/" .. basename .. ".99.debug",
				print_on_error = true,
			},
			-- Debe estar dentro del CWD; si no, opencode/claude code fallan
			-- por permisos (ver docs de permisos de cada herramienta).
			tmp_dir = "./tmp",

			-- Autocompletado de #rules y @files en el buffer de prompt.
			completion = {
				--- Carpetas con SKILL.md propios, formato:
				--- /ruta/<nombre_skill>/SKILL.md
				custom_rules = {
					"scratch/custom_rules/",
				},

				--- Autocompletado de @archivos (defaults razonables;
				--- en repos git respeta .gitignore vía git ls-files).
				files = {},

				source = "native", -- "native" (default), "cmp" o "blink"
			},

			--- Archivos de contexto que se agregan automáticamente buscando
			--- hacia arriba desde el archivo de origen hasta la raíz (cwd).
			md_files = {
				"AGENT.md",
			},
		})

		-- Nota: usa la ÚLTIMA selección visual; por eso el atajo está solo
		-- en modo visual, para no mandar una selección vieja por error.
		vim.keymap.set("v", "<leader>9v", function()
			_99.visual()
		end, { desc = "99: generar desde selección" })

		vim.keymap.set("n", "<leader>9x", function()
			_99.stop_all_requests()
		end, { desc = "99: cancelar peticiones" })

		vim.keymap.set("n", "<leader>9s", function()
			_99.search()
		end, { desc = "99: buscar" })
	end,
}
