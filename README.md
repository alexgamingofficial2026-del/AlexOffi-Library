# 🚀 AlexOffi Library

Una librería de interfaz gráfica (UI) avanzada, minimalista y moderna para Roblox. Diseñada específicamente para scripts de ejecutores (Delta, Fluxus, Xeno, etc.), ofreciendo un rendimiento óptimo y un diseño oscuro elegante.

## ✨ Características

- 🎨 **Diseño Premium:** Estilo oscuro y limpio con animaciones fluidas (TweenService).
- 🖱️ **Arrastrable:** Las ventanas se pueden mover con el ratón o con el dedo (Touch) en dispositivos móviles.
- 🛡️ **Protección Anti-Ban:** Utiliza `syn.protect_gui` y `gethui()` para ocultar la interfaz de los anti-cheats de los juegos.
- ⚙️ **Elementos Variados:** Incluye Toggles, Botones, Sliders, Listas desplegables, Cajas de texto, Keybinds y un avanzado selector de color con modo arcoíris.

## 🚀 Cómo usarlo

Puedes cargar la librería desde tu script usando `loadstring` apuntando al archivo `AlexOffi.lua` de este repositorio.

```lua
-- 1. Cargar la librería (Reemplaza la URL si es necesario)
local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/TU_USUARIO/AlexOffi-Library/main/AlexOffi.lua"))()

-- 2. Iniciar la UI
library:Init()

-- 3. Crear una ventana principal
local window = library:CreateWindow("AlexOffi UI")

-- 4. Añadir elementos (Ejemplos)
window:AddToggle({
    text = "Auto Farm",
    state = false,
    callback = function(state)
        print("Auto Farm:", state)
    end
})

window:AddSlider({
    text = "Velocidad",
    min = 16,
    max = 200,
    value = 16,
    callback = function(value)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = value
    end
})
