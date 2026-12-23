local URL = "https://raw.githubusercontent.com/whirlpooI/Window/refs/heads/main/xyr.lua"
local Library = loadstring(game:HttpGet(URL))()

local Window = Library:CreateWindow({
	Title = "Mi Hub",
	Author = "v1.0",
	Icon = "lucide:infinity",
	Theme = "Navy",
	ToggleKey = Enum.KeyCode.Insert,
})

Window:Tag({ Title = "BETA" })
Window:OnDestroy(function() print("Ventana destruida") end)

local function mostrar(nombre)
	return function(valor) print(nombre, valor) end
end

-- Pestaña simple con un panel
local Inicio = Window:Tab({ Title = "Inicio", Icon = "house" })
local Info = Inicio:Section({ Title = "Información", Icon = "info" })
Info:Hero({ Title = "Mi Hub", Desc = "Título grande" })
Info:Paragraph({
	Title = "Párrafo",
	Desc = "Texto con botón",
	Buttons = { { Title = "Aceptar", Callback = function() print("Aceptar") end } },
})
local Estado = Info:Label({ Title = "Estado", Value = "Listo" })
Info:Note("Nota pequeña")
Info:Divider()
Info:Section("Encabezado")
Info:Space(8)
Info:Button({
	Title = "Notificación",
	Text = "Probar",
	Variant = "Primary",
	Callback = function()
		Estado:Set("Notificado")
		Window:Notify({ Title = "Mi Hub", Content = "Funciona", Type = "success", Duration = 3 })
	end,
})

-- Pestaña con subpestañas: los controles van dentro de cada una
local Principal = Window:Tab({ Title = "Principal", Icon = "swords" })
local Controles = Principal:SubTab("Controles")
local Listas = Principal:SubTab("Listas")
local Medios = Principal:SubTab("Medios")

local Basicos = Controles:Section({ Title = "Controles", Icon = "sliders-horizontal" })
Basicos:Toggle({ Title = "Activar", Flag = "Principal/Activar", Callback = mostrar("Toggle") })
Basicos:Toggle({
	Title = "Con tecla y color",
	Flag = "Principal/TeclaColor",
	Key = "G",
	Color = Color3.fromRGB(92, 170, 255),
	Callback = mostrar("Toggle"),
	ColorCallback = mostrar("Color"),
})
Basicos:ToggleKeybind({ Title = "ToggleKeybind", Key = "J", Flag = "Principal/ToggleKeybind" })
Basicos:ButtonKeybind({ Title = "ButtonKeybind", Callback = function() print("Botón") end })
Basicos:Slider({ Title = "Velocidad", Flag = "Principal/Velocidad", Min = 16, Max = 100, Callback = mostrar("Slider") })
Basicos:Input({ Title = "Nombre", Flag = "Principal/Nombre", Placeholder = "Escribe", Callback = mostrar("Input") })
Basicos:Keybind({ Title = "Tecla", Flag = "Principal/Tecla", Value = "F", Callback = mostrar("Tecla") })
Basicos:Colorpicker({ Title = "Color", Flag = "Principal/Color", Callback = mostrar("Color") })

local Avanzado = Basicos:Group({ Title = "Avanzado", Opened = false })
Avanzado:Toggle({ Title = "Opción oculta", Flag = "Principal/Oculta" })

local Selectores = Listas:Section({ Title = "Listas", Icon = "list" })
local Modo = Selectores:Dropdown({
	Title = "Modo",
	Flag = "Principal/Modo",
	Values = { "Normal", "Rápido" },
	Value = "Normal",
	Callback = mostrar("Modo"),
})
Selectores:Dropdown({
	Title = "Varios",
	Flag = "Principal/Varios",
	Values = { "Uno", "Dos", "Tres" },
	Multi = true,
	AllowNone = true,
	Callback = function(lista) print(table.concat(lista, ", ")) end,
})
Selectores:Button({
	Title = "Actualizar Modo",
	Text = "Actualizar",
	Callback = function() Modo:Refresh({ "Normal", "Rápido", "Seguro" }, true) end,
})
local Tabla = Selectores:Table({
	Rows = { "Fila 1", "Fila 2" },
	Actions = {
		{ Text = "Borrar", Callback = function(indice, _, tabla) tabla:Remove(indice) end },
	},
	Callback = mostrar("Fila"),
})
Selectores:Button({ Title = "Agregar fila", Text = "Agregar", Callback = function() Tabla:Add("Nueva") end })

local Multimedia = Medios:Section({ Title = "Medios", Icon = "image" })
Multimedia:Image({ Title = "Imagen", Image = "lucide:image", AspectRatio = 2 })
Multimedia:Gallery({
	Title = "Galería",
	Items = { { Image = "lucide:star", Title = "Uno" }, { Image = "lucide:heart", Title = "Dos" } },
	Callback = mostrar("Galería"),
})

-- MusicPlayer y TrackList no reproducen audio: conecta aquí tu Sound
local canciones = { { Title = "Canción A", Artist = "Artista" }, { Title = "Canción B" } }
local Reproductor = Multimedia:MusicPlayer({
	Title = "Canción A",
	Artist = "Artista",
	Duration = 120,
	OnPlay = function() print("Play") end,
	OnPause = function() print("Pause") end,
})
local Cola
Cola = Multimedia:TrackList({
	Title = "Canciones",
	Tracks = canciones,
	Callback = function(indice, cancion)
		Cola:SetCurrent(indice, true)
		Reproductor:SetTrack({ Title = cancion.Title, Artist = cancion.Artist, Duration = 120 })
	end,
})

-- Categoría plegable del menú izquierdo
Window:Divider()
local Extras = Window:Section({ Title = "EXTRAS", Opened = true })

local Utilidades = Extras:Tab({ Title = "Utilidades", Icon = "wrench" })
Utilidades:Copy({ Title = "Copiar repositorio", Text = "https://github.com/whirlpooI/Window" })
Utilidades:Code({ Title = "Cargar la UI", Code = 'loadstring(game:HttpGet("' .. URL .. '"))()' })
Utilidades:Discord({ Title = "Discord", Link = "discord.gg/TU-CODIGO" }) -- pon tu invitación
Utilidades:Palette({ Title = "Tema", Callback = function(nombre) Window:SetTheme(nombre) end })
Utilidades:Button({
	Title = "Confirmación",
	Text = "Abrir",
	Callback = function()
		Window:Dialog({
			Title = "Confirmar",
			Content = "¿Continuar?",
			Buttons = { { Title = "No" }, { Title = "Sí", Callback = function() print("Sí") end } },
		})
	end,
})

local Config = Extras:Tab({ Title = "Config", Icon = "save" })
Config:Button({
	Title = "Guardar",
	Text = "Guardar",
	Callback = function()
		local ok = Window:SaveConfig("default")
		Window:Notify({ Title = "Config", Content = ok and "Guardada" or "No se pudo guardar" })
	end,
})
Config:Button({
	Title = "Cargar",
	Text = "Cargar",
	Callback = function()
		local ok = Window:LoadConfig("default")
		Window:Notify({ Title = "Config", Content = ok and "Cargada" or "No hay configuración" })
	end,
})

-- Ajustes y Temas son pestañas ocultas: necesitan botón
local Ajustes = Window:SettingsTab()
local Temas = Window:ThemesTab()
Window:CreateTopbarButton("Ajustes", "settings", function() Window:SelectTab(Ajustes) end)
Window:CreateTopbarButton("Temas", "palette", function() Window:SelectTab(Temas) end)

Window:SelectTab(Inicio)
