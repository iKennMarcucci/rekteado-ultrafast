# Rekteado UltraFast

Shaderpack ligero para Minecraft 26.3 sobre el renderizador **Vulkan**, basado en
[MakeUp - Ultra Fast](https://github.com/javiergcim/MakeUpUltraFast) 9.6a de javiergcim (LGPL-3.0).
Pensado para PvP: muchos FPS, luz clara y texto legible.

## Requisitos

- Minecraft **26.3** con Fabric (probado en Lunar Client).
- Sodium **0.9.3**.
- El **Iris modificado de Rekteado**: [iKennMarcucci/Iris, rama `rekteado-vulkan`](https://github.com/iKennMarcucci/Iris/tree/rekteado-vulkan).
  Con un Iris normal el pack **no carga**, porque usa `lfx_isText` y `lfx_burnFade`, que solo da ese Iris.
- API de gráficos en **Vulkan**.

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

Ajustes usados por Rekteado: exposición 1,2; luz ambiental 3,0; reflejos en modo 1 (imagen volteada);
muestreo temporal en "solo eliminación de ruido".

## Créditos y licencia

- Shader original: **MakeUp - Ultra Fast**, de javiergcim —
  [Modrinth](https://modrinth.com/shader/makeup-ultra-fast-shaders) ·
  [GitHub](https://github.com/javiergcim/MakeUpUltraFast). Su README original está en `README-MakeUp.md`.
- Este pack se distribuye bajo la misma licencia, **LGPL-3.0** (ver `LICENSE`).
  La lista de cambios está en `CREDITOS-Rekteado-UltraFast.md`.
