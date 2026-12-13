# 🚀 AlexOffi Library

<p align="center">
  <img src="https://img.shields.io/badge/Version-1.0.0-blue?style=for-the-badge" alt="Version">
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" alt="License">
  <img src="https://img.shields.io/badge/Roblox-Executor-purple?style=for-the-badge" alt="Roblox">
</p>

Una librería de interfaz gráfica (UI) avanzada, minimalista y moderna para Roblox. Diseñada específicamente para scripts de ejecutores (Delta, Fluxus, Xeno, etc.), ofreciendo un rendimiento óptimo y un diseño oscuro elegante.

## ✨ Características

- 🎨 **Diseño Premium:** Estilo oscuro y limpio con animaciones fluidas (TweenService).
- 🖱️ **Arrastrable:** Las ventanas se pueden mover con el ratón o con el dedo (Touch) en dispositivos móviles.
- 🛡️ **Protección Anti-Ban:** Utiliza `syn.protect_gui`, `gethui()` y otras funciones para ocultar la interfaz de los anti-cheats.
- ⚙️ **Elementos Variados:** Incluye Toggles, Botones, Sliders, Listas, Cajas de texto, Keybinds y un avanzado selector de color con modo arcoíris.

---

## 🚀 Instalación y Carga

Puedes cargar la librería desde tu script usando `loadstring` apuntando al archivo `AlexOffi.lua` de este repositorio.

```lua
-- 1. Cargar la librería
local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/TU_USUARIO/AlexOffi-Library/main/AlexOffi.lua"))()

-- 2. Iniciar la UI (Obligatorio)
library:Init()

-- 3. Crear una ventana principal
local window = library:CreateWindow("AlexOffi UI")
