# Rekteado UltraFast

Shaderpack ligero para Minecraft 26.3 sobre el renderizador **Vulkan**, basado en
[MakeUp - Ultra Fast](https://github.com/javiergcim/MakeUpUltraFast) 9.6a de javiergcim (LGPL-3.0).
Pensado para PvP: muchos FPS, luz clara y texto legible.

## Requisitos

- Minecraft **26.3** con Fabric (probado en Lunar Client).
- Sodium **0.9.3**.
- El **Iris modificado de Rekteado**: [iKennMarcucci/Iris, rama `rekteado-vulkan`](https://github.com/iKennMarcucci/Iris/tree/rekteado-vulkan).
  Con un Iris normal el pack **no carga**, porque usa `lfx_isText` y `lfx_burnFade`, que solo da ese Iris.
  Para DLSS, la escala de render y Reflex hace falta la versión **1.2.0** o posterior.
- API de gráficos **Vulkan u OpenGL** (funciona con las dos).

## Instalación

1. Descarga el `.jar` de Iris y el `.zip` del shader desde las *releases*.
2. Pon el `.jar` en la carpeta `mods/` (quita cualquier otro Iris).
3. Pon el `.zip` en `shaderpacks/` y elígelo en *Opciones → Vídeo → Shader Packs*.

## Qué añade respecto a MakeUp

| Opción (menú *Luz*) | Qué hace |
|---|---|
| Adaptación de exposición | La exposición automática deja de aclarar antes cuando la escena ya está iluminada: las zonas al sol no se queman. |
| Luz ambiental | Aclara las sombras al aire libre sin tocar la luz directa del sol. |
| Minerales brillantes / Intensidad | Las manchas de color de los minerales del Overworld brillan un poco. |
| Brillo de carteles y nicks | El texto de carteles y nombres sale con su color real, sin luz, sombra ni reflejos en agua o vidrio. La tinta luminosa, a plena luz. |
| Luz al quemarte / Intensidad | Mientras ardes iluminas tu alrededor (unos 8 bloques), también en tercera persona, y se apaga poco a poco. |

| Opción (menú *Post*) | Qué hace |
|---|---|
| DLSS (NVIDIA RTX) | Antialiasing y reescalado con IA de NVIDIA: DLAA (resolución nativa, la imagen más limpia), Calidad (67 %), Equilibrado (58 %) o Rendimiento (50 %). Reemplaza al antialiasing del shader y a la escala de render. Ver *DLSS* abajo. |
| Escala de render / Nitidez del reescalado | Dibuja el mundo más pequeño (50–100 %) y lo reescala con un filtro bicúbico sin halos. Más FPS solo si la gráfica es el límite; con las texturas de Minecraft se ve más suave. HUD, chat y crosshair siguen nítidos. |

### DLSS

Funciona solo con gráficas **NVIDIA RTX**, la API **Vulkan** y el Iris de Rekteado **1.2.0 o posterior**.
Además hace falta la carpeta `rekteado-dlss/` dentro de la carpeta del perfil o del juego (al lado de `mods/`), con
`rekteado_dlss.dll` y `nvngx_dlss.dll`: se descarga desde
[rekteado-dlss](https://github.com/iKennMarcucci/rekteado-dlss/releases). Sin esa carpeta, o con otra gráfica, la opción
no hace nada y el shader funciona igual. Si la gráfica ya va sobrada (por ejemplo a 240 FPS en un monitor de 240 Hz),
DLSS mejora la nitidez pero no da más FPS.

El Iris de Rekteado también trae **NVIDIA Reflex** (baja latencia + boost), activado por defecto en gráficas NVIDIA con
driver reciente; no necesita la carpeta de DLSS.

## Rendimiento: 240 FPS estables

Con la configuración y el equipo de abajo, el juego se mantiene en **240 FPS estables** (el tope puesto en 240 para un monitor
de 240 Hz) en partidas y en el lobby de UniversoCraft. En zonas con muchísimos jugadores, cosméticos y hologramas a la vista
puede bajar algo, porque ahí el límite pasa a ser el procesador preparando tantas entidades.

### Equipo de prueba

| | |
|---|---|
| Gráfica | NVIDIA GeForce RTX 4060 (8 GB), driver 621.14 |
| Procesador | AMD Ryzen 7 5800X3D |
| RAM | 32 GB (10 GB asignados a Minecraft) |
| Monitor | 1920×1080, 240 Hz |
| Sistema | Windows 11 |
| Cliente | Lunar Client, Minecraft 26.3 + Fabric, Sodium 0.9.3, Iris modificado de Rekteado |

### Ajustes del shader (Rekteado UltraFast)

Desde la v1.2.1 son los **valores por defecto** del shader: al instalarlo ya viene así (salvo DLSS, que hay que activar).

| Opción | Valor |
|---|---|
| Adaptación de exposición | 1.2 |
| Luz ambiental | 3.0 |
| Nivel mínimo de luz en cuevas | 0.060 |
| Brillo nocturno | 0.70 |
| Calidad de sombras | 3 (alta) |
| Distancia de sombras | corta (75 bloques) |
| Oclusión ambiental | activada, 3 muestras |
| Reflejos | modo 1 (imagen volteada) |
| Reflejo de nubes | desactivado |
| Nubes volumétricas | desactivadas |
| Niebla | desactivada |
| Muestreo temporal | solo eliminación de ruido |
| Intensidad de minerales | 1.0 |
| DLSS | desactivado (DLAA se ve más limpio, pero a 240 FPS cuesta un 15–20 % de los FPS en una RTX 4060) |
| Escala de render | 100 % |

### Ajustes de vídeo de Minecraft

| Opción | Valor |
|---|---|
| API de gráficos | Vulkan (driver Vulkan 1.4.357) |
| FPS máximos | 240 |
| VSync | desactivado |
| Pantalla completa | sí (exclusiva) |
| Distancia de renderizado / simulación | 12 / 12 chunks |
| Mezcla de biomas | 4 |
| Nubes | desactivadas |
| Sombras de entidades | activadas |
| Partículas | reducidas |
| Niveles de mipmap | 4 |

En Lunar Client, el *Multi-Threaded Rendering* está **desactivado**.

## Créditos y licencia

- Shader original: **MakeUp - Ultra Fast**, de javiergcim —
  [Modrinth](https://modrinth.com/shader/makeup-ultra-fast-shaders) ·
  [GitHub](https://github.com/javiergcim/MakeUpUltraFast). Su README original está en `README-MakeUp.md`.
- Este pack se distribuye bajo la misma licencia, **LGPL-3.0** (ver `LICENSE`).
  La lista de cambios está en `CREDITOS-Rekteado-UltraFast.md`.
