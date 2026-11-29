# Rekteado UltraFast v1.2.1

Versión modificada de **MakeUp - Ultra Fast 9.6a**, de javiergcim, distribuida bajo la licencia LGPL-3.0 (ver `LICENSE`).

Shader original:
- https://modrinth.com/shader/makeup-ultra-fast-shaders
- https://github.com/javiergcim/MakeUpUltraFast

## Cambios respecto al original
- Exposición automática con caída ajustable (`EXPOSURE_FALLOFF`), para que las zonas al sol no se quemen.
- Luz ambiental ajustable (`AMBIENT_BRIGHT`): aclara las sombras al aire libre sin tocar la luz directa.
- Minerales del Overworld que brillan (`GLOWING_ORES`, `GLOWING_ORES_STRENGTH`).
- Texto de carteles y nombres a su color real, sin luz, sombra ni reflejos en vidrio o agua (`GLOW_TEXT_STRENGTH`); tinta luminosa a plena luz.
- Luz alrededor del jugador mientras arde, también en tercera persona y apagándose poco a poco (`BURNING_LIGHT`, `BURNING_LIGHT_STRENGTH`).
- v1.1.0: más liviano sin cambiar la imagen. Las sombras no se calculan donde no llega luz directa (caras de espaldas al sol, cuevas, interiores) ni más allá de su distancia; la oclusión ambiental se salta en el cielo y a lo lejos; los rayos de sol se saltan cuando no miras hacia el sol o la luna.
- v1.2.0: opción DLSS (NVIDIA RTX: DLAA, Calidad, Equilibrado, Rendimiento) y escala de render con reescalado bicúbico sin halos (`RENDER_SCALE`, `UPSCALE_SHARPNESS`), con las texturas eligiendo su nivel de detalle como a resolución completa. Necesitan el Iris de Rekteado 1.2.0.
- v1.2.1: la configuración recomendada pasa a ser la de por defecto (luz ambiental 3.0, exposición 1.2, sombras de calidad alta y distancia corta, oclusión con 3 muestras, reflejos en modo 1, sin nubes volumétricas ni niebla, minerales a 1.0).

Algunas funciones necesitan el Iris modificado de Rekteado (`lfx_isText` para el texto, `lfx_burnFade` para el fuego); con un Iris normal el pack no carga.
