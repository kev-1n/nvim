# Configuración de Neovim de kevs

Basada originalmente en la configuración de ThePrimeagen, adaptada y documentada
en español para poder volver a ella en cualquier momento sin perderse.

> **La tecla líder es la barra espaciadora.** Cuando abajo dice `<leader>pf`,
> significa: pulsar espacio, luego `p`, luego `f`.

## Requisitos

- Neovim 0.11 o más nuevo (probada con 0.12)
- [ripgrep](https://github.com/BurntSushi/ripgrep) — lo usa el buscador de texto
- `git`, `make` y un compilador de C — para instalar plugins y parsers
- Una **Nerd Font** activa en el terminal — para que se vean los iconos
  (si ves cuadrados vacíos, es que falta esto)

## Estructura de archivos

```
init.lua                  → punto de entrada, solo carga lua/kevs/
lua/kevs/set.lua          → opciones del editor (números, indentación, etc.)
lua/kevs/remap.lua        → atajos de teclado generales
lua/kevs/init.lua         → automatizaciones (atajos de LSP, limpieza al guardar...)
lua/kevs/lazy_init.lua    → arranque del gestor de plugins (lazy.nvim)
lua/kevs/lazy/*.lua       → un archivo por plugin, cada uno con comentarios
                            explicando qué hace y sus atajos
```

---

## Atajos de teclado

Salvo que se indique otra cosa, funcionan en modo normal.

### Moverse y editar (sin plugins)

| Atajo | Qué hace |
|---|---|
| `J` / `K` (modo visual) | Mueve las líneas seleccionadas abajo / arriba |
| `J` | Une la línea de abajo con la actual sin mover el cursor |
| `Ctrl-d` / `Ctrl-u` | Media página abajo / arriba, manteniendo el cursor centrado |
| `n` / `N` | Siguiente / anterior resultado de búsqueda, centrado en pantalla |
| `=ap` | Re-indenta el párrafo actual sin mover el cursor |
| `Ctrl-c` (modo insertar) | Salir a modo normal (igual que Esc) |
| `Q` | Desactivado (evita entrar por error al modo Ex) |

### Copiar, pegar y borrar

| Atajo | Qué hace |
|---|---|
| `<leader>y` (normal o visual) | Copia al portapapeles del sistema |
| `<leader>Y` | Copia la línea completa al portapapeles del sistema |
| `<leader>p` (modo visual) | Pega encima de la selección **sin perder** lo que tenías copiado |
| `<leader>d` (normal o visual) | Borra sin guardar en ningún registro (no "ensucia" lo copiado) |

### Archivos y búsqueda (telescope + netrw)

| Atajo | Qué hace |
|---|---|
| `<leader>pv` | Abre el explorador de archivos (netrw) |
| `<leader>pf` | Busca archivos del proyecto por nombre |
| `Ctrl-p` | Busca solo entre archivos rastreados por git |
| `<leader>ps` | Busca un texto en todo el proyecto (lo pide por prompt) |
| `<leader>pws` | Busca en el proyecto la palabra bajo el cursor |
| `<leader>pWs` | Igual, pero incluyendo símbolos pegados a la palabra |
| `<leader>vh` | Busca en la ayuda interna de Neovim |

### LSP — entender y modificar código

Se activan solo cuando hay un servidor de lenguaje conectado al archivo.

| Atajo | Qué hace |
|---|---|
| `gd` | Ir a donde está definida la función/variable |
| `K` | Documentación del símbolo bajo el cursor en ventana flotante |
| `<leader>vd` | Ver el error/aviso de la línea en ventana flotante |
| `]d` / `[d` | Saltar al siguiente / anterior error o aviso |
| `<leader>vca` | Acciones de código (arreglos rápidos, imports, etc.) |
| `<leader>vrr` | Listar todos los lugares donde se usa el símbolo |
| `<leader>vrn` | Renombrar el símbolo en todo el proyecto |
| `<leader>vws` | Buscar un símbolo por nombre en todo el proyecto |
| `Ctrl-h` (modo insertar) | Ayuda con los argumentos de la función que estás escribiendo |
| `<leader>zig` | Reiniciar el servidor LSP (si se queda pegado) |
| `<leader>f` | Formatear el archivo actual (también se formatea solo al guardar) |

### Autocompletado (modo insertar)

| Atajo | Qué hace |
|---|---|
| `Ctrl-n` / `Ctrl-p` | Siguiente / anterior sugerencia del menú |
| `Ctrl-y` | Aceptar la sugerencia seleccionada |
| `Ctrl-Espacio` | Abrir el menú de sugerencias manualmente |

### Snippets (plantillas de código, modo insertar)

| Atajo | Qué hace |
|---|---|
| `Ctrl-s` `e` | Expandir el snippet bajo el cursor |
| `Ctrl-s` `;` | Saltar al siguiente hueco del snippet |
| `Ctrl-s` `,` | Volver al hueco anterior |
| `Ctrl-E` | Cambiar entre alternativas si el snippet las tiene |

### Solo en archivos Go

| Atajo | Qué hace |
|---|---|
| `<leader>ee` | Inserta `if err != nil { return err }` |
| `<leader>ea` | Inserta `assert.NoError(err, "")` |
| `<leader>ef` | Inserta `if err != nil { log.Fatalf(...) }` |
| `<leader>el` | Inserta `if err != nil { logger.Error(...) }` |

### Diagnósticos y listas (trouble + quickfix)

| Atajo | Qué hace |
|---|---|
| `<leader>tt` | Panel con todos los errores/avisos del proyecto |
| `]t` / `[t` | Siguiente / anterior ítem del panel |
| `Ctrl-k` / `Ctrl-j` | Siguiente / anterior ítem de la lista quickfix |
| `<leader>k` / `<leader>j` | Siguiente / anterior ítem de la location list |

### Git (fugitive)

| Atajo | Qué hace |
|---|---|
| `<leader>gs` | Abre la ventana de estado de git |
| `<leader>p` (en esa ventana) | `git push` |
| `<leader>P` (en esa ventana) | `git pull --rebase` |
| `<leader>t` (en esa ventana) | `git push -u origin ...` (para estrenar rama) |
| `gu` / `gh` | En un conflicto de merge: quedarse con el cambio izquierdo / derecho |

### Tests (neotest, configurado para Go)

| Atajo | Qué hace |
|---|---|
| `<leader>tr` | Corre el test más cercano al cursor |
| `<leader>ts` | Corre la suite del archivo actual |
| `<leader>ta` | Corre todos los tests del proyecto |
| `<leader>td` | Depura el test más cercano (abre el debugger) |
| `<leader>tv` | Panel resumen de tests |
| `<leader>to` | Salida del último test |
| `<leader>tf` | Corre el archivo de test actual con plenary (para plugins Lua) |
| `<leader>lt` | Corre el archivo actual con PlenaryBustedFile |

### Depuración (nvim-dap)

| Atajo | Qué hace |
|---|---|
| `F8` | Continuar la ejecución |
| `F10` | Pasar a la siguiente línea (step over) |
| `F11` | Entrar en la función (step into) |
| `F12` | Salir de la función (step out) |
| `<leader>b` | Poner / quitar breakpoint |
| `<leader>B` | Breakpoint con condición |
| `<leader>dr` | Panel REPL |
| `<leader>ds` | Panel de la pila de llamadas |
| `<leader>dS` | Panel de variables (scopes) |
| `<leader>dw` | Panel de watches |
| `<leader>db` | Panel de breakpoints |
| `<leader>dc` | Panel de consola |

### Temas y apariencia

| Atajo | Qué hace |
|---|---|
| `<leader>vc` | Selector de temas con vista previa en vivo |
| `<leader>zt` | Activar / desactivar el fondo transparente |
| `<leader>zz` | Modo zen (escritura centrada, ancho 90) |
| `<leader>zZ` | Modo zen minimalista (ancho 80, sin números) |
| `<leader>u` | Panel con el historial completo de deshacer |

### Inteligencia artificial

| Atajo | Qué hace |
|---|---|
| `<leader>a` | Menú de acciones de CodeCompanion (explicar, refactorizar...) |
| `<leader>c` | Mostrar / ocultar el chat de CodeCompanion |
| `ga` (modo visual) | Enviar la selección al chat |
| `<leader>9v` (modo visual) | 99: generar/editar código a partir de la selección |
| `<leader>9x` | 99: cancelar todas las peticiones en curso |
| `<leader>9s` | 99: buscar |

### Terminal, sistema y extras

| Atajo | Qué hace |
|---|---|
| `Ctrl-f` | Abre tmux-sessionizer en una ventana nueva (cambiar de proyecto) |
| `Alt-h` / `Alt-H` | tmux-sessionizer en split vertical / ventana nueva |
| `<leader>s` | Buscar y reemplazar la palabra bajo el cursor en el archivo |
| `<leader>x` | Dar permisos de ejecución al archivo actual |
| `<leader><leader>` | Recargar el archivo de configuración actual |
| `<leader>ca` | Animación "make it rain" (puro ocio) |

---

## Plugins y qué función cumplen

### Infraestructura

| Plugin | Función |
|---|---|
| **lazy.nvim** | El gestor: instala, actualiza y carga todos los demás plugins. `:Lazy` para verlo |
| **plenary** | Librería de utilidades que necesitan telescope, neotest y otros. También corre tests de Lua |
| **mason** | Instalador de herramientas externas: servidores LSP, debuggers. `:Mason` para verlo |

### Escribir código

| Plugin | Función |
|---|---|
| **nvim-lspconfig + mason-lspconfig** | Conectan Neovim con los servidores de lenguaje: errores en vivo, ir a definición, renombrar... Instalados: clangd (C/C++), lua_ls, gopls (Go), rust_analyzer, vtsls (TS/JS), tailwindcss |
| **nvim-cmp** | El menú de autocompletado que aparece al escribir |
| **LuaSnip + friendly-snippets** | Plantillas de código expandibles, con una colección lista para muchos lenguajes |
| **conform** | Formatea el código al guardar (clang-format, stylua, gofmt, prettier, mix) |
| **nvim-treesitter** | Entiende la estructura real del código: mejor resaltado de sintaxis e indentación |
| **treesitter-context** | Fija arriba la función/clase en la que estás cuando su inicio sale de pantalla |
| **fidget** | Indicador discreto del progreso del LSP abajo a la derecha |

### Buscar y navegar

| Plugin | Función |
|---|---|
| **telescope** | Buscador difuso de todo: archivos, texto, ayuda, temas |
| **trouble** | Panel con todos los errores y avisos del proyecto en un solo lugar |
| **undotree** | Historial de deshacer como árbol: recupera cualquier estado pasado del archivo |

### Git

| Plugin | Función |
|---|---|
| **vim-fugitive** | Git dentro del editor: estado, commits, push/pull, resolver conflictos |

### Tests y depuración

| Plugin | Función |
|---|---|
| **neotest + neotest-golang** | Correr tests de Go desde el editor y ver resultados en línea |
| **nvim-dap + nvim-dap-ui** | Debugger visual: breakpoints, avanzar paso a paso, inspeccionar variables |
| **mason-nvim-dap** | Instala los adaptadores de debug (delve para Go) |

### Inteligencia artificial

| Plugin | Función |
|---|---|
| **codecompanion** | Chat y acciones de IA con Gemini (necesita la variable de entorno `GEMINI_API_KEY`) |
| **99** | Generación de código con agentes (opencode / claude code) desde la selección visual |

### Apariencia

| Plugin | Función |
|---|---|
| **tokyonight, rose-pine, gruvbox, catppuccin, kanagawa, nightfox, everforest, brightburn** | Los 8 temas instalados; el activo se elige con una línea en `colors.lua` |
| **lualine** | La barra de estado: modo, rama git, cambios, errores, archivo, posición |
| **nvim-web-devicons** | Iconos de archivos en telescope, trouble y lualine |

### Lenguajes específicos y juegos

| Plugin | Función |
|---|---|
| **php.nvim** | Mejoras para PHP |
| **jai.vim** | Sintaxis del lenguaje Jai (borrar si no se usa) |
| **golf** | Minijuego: resolver ediciones en la menor cantidad de teclas (`:Golf`) |
| **vim-be-good** | Minijuegos para entrenar movimientos (`:VimBeGood`) |
| **cellular-automaton** | La animación de la lluvia (`<leader>ca`) |

---

## Look & feel

### Tema y transparencia

- El tema por defecto se elige **editando una sola línea** al inicio de
  `lua/kevs/lazy/colors.lua`:

  ```lua
  vim.g.tema_por_defecto = "nightfox"   -- vale cualquier variante de abajo
  ```

- El fondo es **transparente**: se ve el fondo del terminal a través del editor.
- Temas instalados y sus variantes (todas funcionan con `:colorscheme <nombre>`):
  - **tokyonight**: `tokyonight-night`, `tokyonight-storm`, `tokyonight-moon`, `tokyonight-day` (claro)
  - **rose-pine**: `rose-pine-main`, `rose-pine-moon`, `rose-pine-dawn` (claro)
  - **gruvbox**: `gruvbox` (oscuro o claro según `:set background`)
  - **catppuccin**: `catppuccin-mocha`, `catppuccin-macchiato`, `catppuccin-frappe`, `catppuccin-latte` (claro)
  - **kanagawa**: `kanagawa-wave`, `kanagawa-dragon`, `kanagawa-lotus` (claro)
  - **nightfox**: `nightfox`, `duskfox`, `nordfox`, `terafox`, `carbonfox`, `dayfox` y `dawnfox` (claros)
  - **everforest**: `everforest` (oscuro o claro según `:set background`)
  - **brightburn**: `brightburn`
- La transparencia es **global e independiente del tema**: el interruptor es
  `vim.g.transparent_enabled` (en `lua/kevs/lazy/colors.lua`). Una
  automatización la reaplica cada vez que cambia el tema, sea cual sea, y sin
  estropear los colores del texto.
- Para probar temas: `<leader>vc` abre un selector con vista previa en vivo.
  Para alternar la transparencia: `<leader>zt`.
- Los temas no gastan tiempo de arranque: solo se carga el que está en uso.
  Al abrir el selector (`<leader>vc`) se cargan todos automáticamente para
  poder listarlos.

### Cómo se muestran los errores

- **Sin texto inline**: los errores no se escriben al final de la línea
  (decisión deliberada, para no llenar la pantalla de ruido). El detalle
  se lee con `<leader>vd`.
- **Iconos en la columna izquierda**:  error,  aviso,  pista,  info.
- **Ventana flotante con borde redondeado** al pulsar `<leader>vd`, para leer
  el mensaje completo con calma.

### Detalles visuales

- Números de línea **relativos** (el actual en absoluto): facilita saltos
  como `5j`.
- **Línea actual resaltada** suavemente (`cursorline`).
- **Guía vertical en la columna 80** como referencia de ancho.
- Al copiar texto, lo copiado **parpadea 150 ms** para confirmar qué se copió.
- El cursor es **un bloque en todos los modos** (herencia de ThePrimeagen;
  quitar `vim.opt.guicursor = ""` de `set.lua` para volver al normal).
- Siempre hay **8 líneas de margen** entre el cursor y el borde de la pantalla.
- La columna de signos siempre está visible: el texto no "salta" cuando
  aparece el primer error.
- Menú de autocompletado y su documentación **con bordes**, a juego con las
  ventanas flotantes de diagnóstico.
- La **barra de estado** (lualine) se adapta sola al tema elegido y es única
  para toda la ventana, aunque haya varios splits.
- **Modo zen** para escribir sin distracciones: `<leader>zz` / `<leader>zZ`.

### Requisito visual

Todos los iconos dependen de una **Nerd Font** en el terminal
([nerdfonts.com](https://www.nerdfonts.com)). Sin ella se ven cuadrados o
símbolos rotos, pero nada deja de funcionar.
