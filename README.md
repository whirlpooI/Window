# DanHub UI

Librería de interfaz para Roblox (Luau). Archivo: `xyr.lua`. Ejemplo con todo: `example.lua`.

## Índice

1. Cargar
2. Ventana
3. Pestañas
4. Categorías del menú
5. Subpestañas
6. Paneles y grupos
7. Controles
8. Flags y configuración
9. Ventana: métodos
10. Temas, iconos, imágenes
11. Objeto `Library`
12. Requisitos
13. Errores comunes

## 1. Cargar

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/whirlpooI/Window/refs/heads/main/xyr.lua"))()
```

No edites `xyr.lua`. Tu código va en otro archivo.

## 2. Ventana

```lua
local Window = Library:CreateWindow({ Title = "Mi Hub", Author = "v1.0" })
```

Todas las opciones son opcionales.

| Opción | Tipo | Por defecto | Efecto |
|---|---|---|---|
| `Title` | texto | `"DanHub"` | Nombre arriba a la izquierda |
| `Author` | texto | `Version` o `"v1.0"` | Texto bajo el título |
| `Version` | texto | | Se muestra solo si no hay `Author` |
| `Icon` | icono | `"lucide:infinity"` | Icono de la ventana y del botón flotante |
| `Theme` | texto | `"Navy"` | Tema inicial |
| `Accent` | `Color3` | el del tema | Color de acento. Solo aplica en Navy |
| `ToggleKey` | `Enum.KeyCode` | `Insert` | Muestra u oculta la ventana |
| `Size` | `UDim2.fromOffset` | 720 × 470 | Tamaño inicial |
| `MinSize` | `Vector2` | 560, 350 | Límite inferior al redimensionar |
| `MaxSize` | `Vector2` | 850, 560 | Límite superior al redimensionar |
| `Resizable` | booleano | `true` | `false` quita el redimensionador |
| `DeferOpen` | booleano | `false` | No muestra la ventana hasta `FinishInitialization` |

Con `DeferOpen`, crea todo y al final llama `Window:FinishInitialization(pestaña)`.

Solo hay una ventana. Crear otra destruye la anterior.

Lo que la ventana trae sola:

- Arrastrar la barra superior la mueve.
- Doble toque en la barra superior, o arrastrarla hasta el borde de arriba, maximiza.
- La esquina inferior derecha redimensiona.
- Botón `-`: minimiza a un botón flotante. Tocarlo reabre.
- Botón `x`: pide confirmación y destruye la ventana.
- `Search...`: atenúa los controles cuyo título no coincide.
- Tocar el avatar, abajo a la izquierda, abre el perfil.

## 3. Pestañas

```lua
local Inicio = Window:Tab({ Title = "Inicio", Icon = "house" })
```

| Opción | Efecto |
|---|---|
| `Title` | Texto del botón |
| `Icon` | Icono |
| `Locked` | `true` impide abrirla. No la atenúa; `tab:Lock()` sí |
| `Hidden` | `true` no crea botón visible. Se abre con `Window:SelectTab(tab)` |

La primera pestaña visible queda seleccionada.

| Método | Efecto |
|---|---|
| `tab:Section(opciones)` | Crea un panel |
| `tab:SubTab("Nombre")` | Crea una subpestaña |
| `tab:Select()` | La abre |
| `tab:SetTitle("Nuevo")` | Cambia el nombre |
| `tab:Lock()` / `tab:Unlock()` | Bloquea o desbloquea |
| `tab:IsVisible()` | `true` si está seleccionada y la ventana abierta |
| `tab:Destroy()` | La elimina |

Una pestaña también acepta cualquier control: `tab:Toggle({...})`.

## 4. Categorías del menú

Agrupan pestañas en el menú izquierdo y se pliegan.

```lua
local Extras = Window:Section({ Title = "EXTRAS", Opened = true })
local Utilidades = Extras:Tab({ Title = "Utilidades", Icon = "wrench" })
Window:Divider()
```

`Opened = false` la crea plegada. `Window:Divider()` dibuja una línea en el menú.

| Método | Efecto |
|---|---|
| `categoria:Tab(opciones)` | Crea una pestaña dentro |
| `categoria:Open()` / `:Close()` / `:Toggle()` | Despliega o pliega |
| `categoria:IsOpen()` | `true` si está desplegada |
| `categoria:SetTitle(texto)` | Cambia el nombre |
| `categoria:Destroy()` | La elimina con sus botones |

Aquí `Toggle()` pliega. No crea un interruptor.

## 5. Subpestañas

Son los botones de la barra superior. `SubTab` recibe texto, no una tabla.

```lua
local Principal = Window:Tab({ Title = "Principal", Icon = "swords" })
local Controles = Principal:SubTab("Controles")
local Listas = Principal:SubTab("Listas")

Controles:Toggle({ Title = "Activar" })
Listas:Dropdown({ Title = "Modo", Values = { "A", "B" } })
```

- Una subpestaña acepta `Section` y todos los controles.
- La primera creada queda seleccionada.
- No hay subpestañas dentro de subpestañas.
- Si mezclas controles o paneles directos en la pestaña con `SubTab`, los directos van a una subpestaña llamada `Inicio`.

Abrir una desde código:

```lua
Window:Select(2, 1) -- pestaña 2, subpestaña 1
```

Los números siguen el orden de creación y cuentan las pestañas ocultas. Con una pestaña inexistente da error; con una subpestaña inexistente queda vacía.

## 6. Paneles y grupos

**Panel**: bloque con título. Se crea con `Section` sobre una pestaña o subpestaña.

```lua
local Panel = Controles:Section({ Title = "Ajustes", Icon = "settings" })
Panel:Toggle({ Title = "Opción" })
```

Un control puesto directo en la pestaña o subpestaña cae en el último panel creado. Si no hay, se crea uno sin título.

**Grupo**: bloque plegable dentro de un panel o de otro grupo.

```lua
local Grupo = Panel:Group({ Title = "Avanzado", Opened = false })
Grupo:Slider({ Title = "Valor", Min = 0, Max = 10 })
```

`Section` cambia según dónde se llame:

| Llamada | Resultado |
|---|---|
| `Window:Section` | Categoría del menú |
| `tab:Section`, `subtab:Section` | Panel |
| `panel:Section`, `grupo:Section` | Encabezado de texto |

## 7. Controles

Forma: `destino:Control(opciones)`. El destino es pestaña, subpestaña, panel o grupo.

### Opciones comunes

| Opción | Efecto | Disponible en |
|---|---|---|
| `Title` | Nombre | Todos menos `Divider`, `Space`, `Table` |
| `Desc` | Texto explicativo | Toggle, Button, Copy, Code, Slider, Input, Keybind, Dropdown, Colorpicker, Label, Paragraph, Hero, Section, Group, TrackList |
| `Icon` | Icono junto al nombre | Los mismos, menos Code |
| `Flag` | Identificador para guardar | Toggle, Slider, Input, Keybind, Dropdown, Colorpicker |
| `Locked` | Empieza bloqueado | Todos menos Copy, Divider, Space, Table |

### Métodos comunes

Los devuelven todos menos `Divider`, `Space` y `Table`.

| Método | Efecto |
|---|---|
| `:SetTitle(texto)` | Cambia el nombre |
| `:SetDesc(texto)` | Cambia la descripción. `""` la oculta |
| `:SetVisible(bool)` | Muestra u oculta |
| `:Lock()` / `:Unlock()` | Bloquea o desbloquea |
| `:Highlight()` | Destello para llamar la atención |
| `:Destroy()` | Lo elimina |

`silent = true` como segundo argumento de `Set` cambia el valor sin llamar al `Callback`.

### Toggle

Interruptor.

| Opción | Efecto |
|---|---|
| `Value` o `Default` | Estado inicial. Con `true` el `Callback` se ejecuta al crearlo |
| `Callback(estado)` | Al cambiar |
| `Key` | Añade tecla que lo alterna. `"G"` o `Enum.KeyCode.G` |
| `Color` | Añade selector de color |
| `ColorCallback(color)` | Al cambiar ese color |

Métodos: `Set(bool, silent)`, `Get()`.

`ToggleKeybind` es un Toggle con `Key = "G"` por defecto.

### Button

| Opción | Efecto |
|---|---|
| `Text` | Texto del botón. Por defecto `"Run"` |
| `Callback()` | Al tocar |
| `Key` | Tecla que lo ejecuta |
| `Variant = "Primary"` | Botón relleno con el acento |
| `Color` | Botón relleno con ese color |

`ButtonKeybind` es un Button con `Key = "H"` por defecto.

### Copy

Botón que copia texto.

| Opción | Efecto |
|---|---|
| `Title` | Por defecto `"Copiar"` |
| `Text` | Texto, o función que lo devuelve |
| `Callback(ok)` | Después de copiar |
| `Notify = false` | Sin notificación |

### Code

Bloque de código con botón de copiar.

| Opción | Efecto |
|---|---|
| `Title` | Por defecto `"Código"` |
| `Code` o `Text` | Contenido |
| `OnCopy()` | Al tocar copiar |

Método: `SetCode(texto)`.

### Slider

| Opción | Efecto |
|---|---|
| `Min`, `Max` | Límites. 0 y 100 |
| `Value` o `Default` | Inicial. Por defecto `Min` |
| `Value = { Min=, Max=, Default= }` | Forma alternativa |
| `Step` | Incremento. 1. Acepta decimales |
| `Suffix` | Texto tras el número, ej. `"%"` |
| `Callback(n)` | Cada vez que cambia |
| `Released(n)` | Al soltar |

Métodos: `Set(n, silent)`, `Get()`, `SetMin(n)`, `SetMax(n)`.

### Input

Cuadro de texto.

| Opción | Efecto |
|---|---|
| `Value` o `Default` | Texto inicial |
| `Placeholder` | Texto de ayuda |
| `Numeric` | Si no es número, queda vacío |
| `Multiline` o `Type = "Textarea"` | Varias líneas |
| `Height` | Alto en multilínea. 80 |
| `Callback(texto)` | Al salir del cuadro |

Métodos: `Set(texto, silent)`, `Get()`. Siempre devuelve texto; usa `tonumber` si necesitas número.

### Keybind

Asigna una tecla. Requiere teclado.

| Opción | Efecto |
|---|---|
| `Value` o `Default` | Tecla inicial |
| `Callback(tecla)` | Al presionar la tecla |
| `OnChange` o `Changed` | Al reasignarla |
| `CanChange = false` | No se puede reasignar |

`Escape` al reasignar la deja en `Ninguna`. Métodos: `Set(tecla)`, `Get()` (devuelve `Enum.KeyCode`).

### Dropdown

Lista de opciones.

| Opción | Efecto |
|---|---|
| `Values` | Lista de textos, o de tablas con `Title` |
| `Value` o `Default` | Selección inicial. Lista si `Multi` |
| `Multi` | Permite varias |
| `AllowNone` | Permite dejar sin selección |
| `Searchable` o `SearchBarEnabled` | Buscador. Automático con más de 8 |
| `Placeholder` | Texto sin selección. `"Ninguno"` |
| `Callback(valor)` | Recibe la opción, o una lista si `Multi` |

| Método | Efecto |
|---|---|
| `Set(valor, silent)` o `Select` | Selecciona |
| `Get()` | Selección actual |
| `Refresh(lista, conservar)` | Cambia las opciones. Sin `conservar` borra la selección |
| `Open()`, `Close()`, `Toggle()`, `IsOpen()` | Controlan la lista |

### Colorpicker

También `ColorPicker`.

| Opción | Efecto |
|---|---|
| `Default`, `Value` o `Color` | Color inicial. Blanco |
| `Callback(color)` | Al cambiar |

Métodos: `Set(color, silent)` o `Update`, `Get()`.

### Label

Nombre a la izquierda, valor a la derecha. Opciones: `Title`, `Value`, `Color`.
Métodos: `Set(valor)`, `Get()`, `SetColor(color)`.

### Paragraph

| Opción | Efecto |
|---|---|
| `Color` | Color del título |
| `Align` | `"Left"`, `"Center"`, `"Right"` |
| `Buttons` | `{ { Title = , Callback = } }` |

### Note

Texto pequeño. `destino:Note("texto")` o `{ Title, Text, Color }`. `Content` y `Desc` sirven como `Text`.
Método: `SetText(texto)`.

### Hero, Section, Divider, Space

```lua
panel:Hero({ Title = "Título grande", Desc = "Detalle" })
panel:Section("Encabezado")
panel:Divider()
panel:Space(12) -- alto en píxeles, 8 por defecto
```

### Image

| Opción | Efecto |
|---|---|
| `Image` | Ver sección 10 |
| `AspectRatio` | Proporción. 16/9 |
| `Radius` | Esquinas. 8 |

### Gallery

Cuadrícula de imágenes seleccionables.

| Opción | Efecto |
|---|---|
| `Items` | Lista de imágenes, o `{ Image, Title }` (`Name` sirve como `Title`) |
| `TileSize` | Lado de cada una. 80 |
| `Selected` | Índice inicial. 1 |
| `SelectedColor` | Borde de la elegida |
| `Radius` | Esquinas. 8 |
| `Callback(indice, elemento)` | Al elegir |

Métodos: `Select(indice, silent)`, `Get()`.

### Discord

Abre una tarjeta de invitación. `{ Title, Link }` (`Url` también sirve), o solo el enlace como texto.
En celular copia el enlace; en PC intenta abrir Discord.
Métodos: `SetLink(enlace)`, `GetLink()`.

### Palette

Muestra los temas. No cambia el tema sola.

```lua
panel:Palette({ Title = "Tema", Callback = function(nombre) Window:SetTheme(nombre) end })
```

### Table

Lista de textos con botones por fila.

| Opción | Efecto |
|---|---|
| `Rows` | Lista de textos |
| `Callback(indice, valor)` | Al seleccionar una fila |
| `Actions` | `{ { Text = , Callback = function(indice, valor, tabla) } }` |

`Text` puede ser `function(seleccionada)`.

| Método | Efecto |
|---|---|
| `Select(i)` | Selecciona |
| `Selected()` | Devuelve índice y valor |
| `Add(valor, i)` | Agrega. Sin `i`, al final |
| `Set(i, valor)` | Reemplaza |
| `Remove(i)` | Elimina |

### TrackList

Lista de canciones.

| Opción | Efecto |
|---|---|
| `Title` | Por defecto `"Lista"` |
| `Tracks` | `{ { Title = , Artist = } }` |
| `Current` | Índice marcado |
| `MaxHeight` | Alto máximo. 232 |
| `Callback(indice, cancion)` | Al tocar una |

Métodos: `SetCurrent(i, sonando)`, `SetPlaying(bool)`, `GetCurrent()`, `Refresh(lista)`.

### MusicPlayer

Solo es la interfaz. **No reproduce audio**: el sonido y el progreso los manejas tú.

| Opción | Efecto |
|---|---|
| `Title`, `Artist`, `Cover` | Datos de la canción |
| `Duration` | Segundos |
| `Volume` | 0 a 1. 0.5 |
| `Playing`, `Shuffle` | Booleanos |
| `Repeat` | `"all"` o `"one"` |
| `ShowVolume = false` | Oculta el volumen |
| `OnPlay`, `OnPause`, `OnPrev`, `OnNext` | Botones |
| `OnShuffle(bool)`, `OnRepeat(modo)` | Modos |
| `OnSeek(segundos)`, `OnVolume(0-1)` | Barras |

| Método | Efecto |
|---|---|
| `SetTrack({ Title, Artist, Duration, Cover })` | Cambia la canción |
| `SetProgress(posicion, duracion)` | Mueve la barra |
| `SetPlaying(bool)`, `IsPlaying()` | Estado |
| `SetVolume(0-1)`, `GetVolume()` | Volumen |
| `SetShuffle(bool)`, `SetRepeat(modo)` | Modos |

## 8. Flags y configuración

```lua
Window:SaveConfig("default") -- true o false
Window:LoadConfig("default") -- true o false
```

- Archivo: `DanHub_default.json` en la carpeta del executor.
- Se guardan: Toggle y su color, Slider, Input, Keybind, Dropdown, Colorpicker.
- Cargar ejecuta los callbacks de los valores restaurados. Keybind no.
- Carga después de crear todos los controles.
- Un Dropdown cuyas opciones son tablas no se restaura. Usa textos.

Sin `Flag`, el identificador es `NombreDelPanel/Título` (sin título de panel, el de la pestaña). Dos controles iguales se pisan. Pon `Flag` único:

```lua
Panel:Slider({ Title = "Velocidad", Flag = "Jugador/Velocidad" })
```

`Window.Flags["Jugador/Velocidad"]` expone `get()` y `set(valor)`.

## 9. Ventana: métodos

### Contenido y navegación

| Método | Efecto |
|---|---|
| `Tab(opciones)`, `Section(opciones)`, `Divider()` | Secciones 3 y 4 |
| `SelectTab(tab o numero)` | Abre una pestaña |
| `Select(numero, sub)` | Abre pestaña y subpestaña |
| `FinishInitialization(tab)` | Muestra la ventana con `DeferOpen` |
| `SettingsTab()` | Pestaña oculta de ajustes |
| `ThemesTab()` | Pestaña oculta de temas |

`SettingsTab` y `ThemesTab` no tienen botón. Créalo:

```lua
local Ajustes = Window:SettingsTab()
Window:CreateTopbarButton("Ajustes", "settings", function()
	Window:SelectTab(Ajustes)
end)
```

`CreateTopbarButton(nombre, icono, funcion)`: el nombre no se muestra; el icono debe ser de Lucide.

### Avisos

```lua
local aviso = Window:Notify({ Title = "Hola", Content = "Mensaje", Type = "success", Duration = 3 })
```

| Opción de `Notify` | Efecto |
|---|---|
| `Title`, `Content` | Texto |
| `Type` | `"success"`, `"warning"`, `"error"` |
| `Color` | Color propio |
| `Icon`, `Image` | Icono o imagen |
| `Duration` | Segundos. 4. `0` no se cierra sola |
| `Transparency` | Fondo. 0.16 |
| `Callback()` | Al tocarla |

Devuelve un objeto con `Close()`. Con las notificaciones apagadas no devuelve nada.

```lua
Window:Dialog({
	Title = "Salir",
	Content = "¿Seguro?",
	Buttons = { { Title = "No" }, { Title = "Sí", Callback = function() Window:Destroy() end } },
})
```

Sin `Buttons` muestra `OK`.

```lua
local etiqueta = Window:Tag({ Title = "BETA", Color = Color3.fromRGB(255, 200, 80) })
etiqueta:SetTitle("v2")
```

La etiqueta tiene `SetTitle`, `SetColor`, `Set(texto o { Title, Color })` y `Destroy`.

### Control de la ventana

| Método | Efecto |
|---|---|
| `Open()` / `Restore()` | Abre |
| `Close()` / `Minimize()` | Minimiza |
| `Toggle()` | Alterna |
| `ToggleMaximize()` / `ToggleFullscreen()` | Maximiza o restaura |
| `Destroy()` | Elimina todo |
| `Center()` | Centra |
| `SetSize(UDim2)` | Tamaño, dentro de los límites |
| `SetScale(porcentaje)` | Escala. 100 es normal |
| `SetUIScale(factor)` | Escala. 1 es normal |
| `IsResizable(bool)` | Activa o desactiva redimensionar. No consulta, asigna |
| `SetTitle(texto)`, `SetAuthor(texto)` | Encabezado |
| `SetKey(keycode)` / `SetToggleKey` | Tecla del menú |
| `SetNotifications(bool)` | Activa o apaga avisos |
| `SetTheme(nombre)` | Cambia el tema. Nombre inválido: Navy |
| `SetAccent(color)` | Cambia el acento |
| `SetRainbow(bool)` | Acento arcoíris |
| `SetBackground(imagen, transparencia)` | Fondo. `nil` lo quita |
| `SetBackgroundTransparency(n)` | Transparencia de la ventana |
| `SetFloatImage(imagen)` | Imagen del botón flotante |
| `OpenInvite(enlace)` | Tarjeta de Discord |
| `LockAll()` / `UnlockAll()` | Bloquea o desbloquea todos los controles |

`SetWatermark`, `SetFPS`, `SetClock` y `ToggleTransparency` existen pero no hacen nada.

### Eventos

```lua
Window:OnOpen(function() end)    -- al reabrir
Window:OnClose(function() end)   -- al minimizar
Window:OnDestroy(function() end) -- apaga aquí tus bucles
```

Propiedades de lectura: `Window.Destroyed`, `Window.Maximized`, `Window.Current`, `Window.Tabs`.

## 10. Temas, iconos, imágenes

Temas: `Navy`, `Azul`, `Cian`, `Turquesa`, `Esmeralda`, `Lima`, `Dorado`, `Naranja`, `Rojo`, `Carmesí`, `Rosa`, `Morado`, `Violeta`, `Café`, `Gris`, `Negro`.

**Iconos** (`Icon`):

- Lucide: `"house"` o `"lucide:house"`. Nombres en https://lucide.dev/icons
- Solar: `"solar:nombre"`
- Roblox: `"rbxassetid://123"`

**Imágenes** (`Image`, `Cover`, `Items`, `SetBackground`, `SetFloatImage`): lo anterior, un id numérico, o una URL `http` (se descarga al executor).

Un icono que no existe queda vacío, sin error.

## 11. Objeto `Library`

| Elemento | Contenido |
|---|---|
| `Library:CreateWindow(config)` | Crea la ventana |
| `Library:Notify(opciones)` | Aviso en la última ventana |
| `Library:OnThemeChanged(function(tema, nombre) end)` | Al cambiar el tema |
| `Library.LoadImageId(imagen, function(id) end)` | Resuelve una imagen |
| `Library.Theme` | Colores actuales: `Accent`, `Text`, `Sub`, `Bg`, `Panel`, `Element`, `ElementHover`, `Off`, `Border`, `Danger` |
| `Library.Fonts` | `Bold`, `Body`, `Medium` |
| `Library.Themes`, `Library.ThemeOrder` | Temas y su orden |
| `Library.LastWindow` | Última ventana creada |

## 12. Requisitos

- Obligatorio: `loadstring` y `game:HttpGet`.
- Guardar configuración: `writefile`, `readfile`.
- Imágenes por URL: `writefile`, `isfile`, `getcustomasset`.
- Copiar: `setclipboard`.

Conexiones que hace la librería: iconos desde `github.com/Footagesus/Icons` al cargar; datos del perfil desde Roblox o `roproxy.com`; invitaciones desde la API de Discord.

## 13. Errores comunes

| Problema | Causa |
|---|---|
| No carga | La URL no es la RAW |
| `SubTab` falla o se ve raro | Se pasó una tabla en vez de texto |
| Aparece una subpestaña `Inicio` | Hay controles directos en una pestaña con subpestañas |
| La configuración mezcla valores | `Flag` repetido o ausente |
| Desapareció la otra ventana | Solo puede haber una |
| Sin iconos | Falló la descarga de iconos o el nombre no existe |
