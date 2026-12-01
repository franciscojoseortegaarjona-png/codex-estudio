# Migración de herramientas a Codex

Fecha de verificación: 1 de diciembre de 2026. Coste: 0 €. La preparación se hizo en el entorno Cloud actual. El único adjunto recibido es el texto del plan. La recuperación de conversaciones, proyectos, preferencias e instrucciones de Claude queda pendiente hasta recibir la exportación.

## Ubicación y alcance

- Proyecto: `/workspace/codex-estudio`. Abre esa carpeta como raíz del proyecto para que Codex pueda descubrir `.agents/skills` y leer `AGENTS.md`. El archivo recoge las condiciones de la solicitud.
- Repositorios públicos clonados: `/workspace/work/repos`. `repositorios.tsv` registra las nueve URL y los commits completos. Son copias locales. Para reutilizar en otro entorno, se pueden volver a clonar por commit.
- Dependencias: `node` para utilidades npm, `remotion` para vídeo, `python/.venv` para multimedia y `torch/.venv` para PyTorch CPU. Los dos proyectos npm tienen sus archivos lock. Los dos entornos Python tienen `requirements.lock`. El entorno multimedia reutiliza NumPy y SciPy de la imagen base.
- Pesos: `models`. `modelos.sha256` permite comprobar la integridad de los archivos principales descargados. Los proyectos proceden de GitHub. Se usaron los registros de distribución oficiales para paquetes y los repositorios de modelos enlazados por sus mantenedores para Piper, Whisper y Supertonic.
- Resultados sintéticos y scripts: `demo`. Toda la inferencia fue local. No se contrató ningún servicio ni se publicaron archivos privados.
- Alcance permanente: se escribió la configuración a nivel de proyecto porque las rutas globales y `/workspace/.agents` son de solo lectura aquí. La instalación ya existe en este entorno. Su disponibilidad en otros chats depende de usar este proyecto o de una configuración Cloud reutilizable publicada y verificada. No se ha publicado una plantilla ni probado otro chat.

## Herramientas, licencia y prueba

| Herramienta | Versión y estado | Prueba o uso |
|---|---|---|
| Remotion y paquetes CLI, Transitions, Web Renderer | 4.0.548, instalados. Licencia de Remotion con condiciones de gratuidad | Composición compilada. WebM de 640×360, 48 fotogramas, 24 fps y 2 s renderizado en Chrome, con movimiento y fundido entre escenas. [Código y licencia](https://github.com/remotion-dev/remotion) |
| HyperFrames | 0.10.4, instalado. Apache-2.0 | Analizó silencios y sonoridad en modo local de señal. El render de vídeo de HyperFrames no se ha verificado. [Código](https://github.com/heygen-com/hyperframes) |
| FFmpeg y FFprobe | 7.1.5, preexistentes. Licencia según compilación y códecs | MP4 H.264 sintético de 84 fotogramas con fundido. Filtro paso alto, normalización, WAV PCM mono a 16 kHz y verificación de metadatos. [Código](https://github.com/FFmpeg/FFmpeg) |
| Piper TTS | 1.8.0, instalado. GPL-3.0 | WAV de locución castellana con `es_ES-sharvard-medium`. Conserva la atribución del conjunto de datos según la ficha de voz. [Código](https://github.com/OHF-Voice/piper1-gpl) · [Ficha de voz](https://huggingface.co/rhasspy/piper-voices/blob/main/es/es_ES/sharvard/medium/MODEL_CARD) |
| Kokoro ONNX | 0.6.1, instalado. Pesos INT8 v1.0 | WAV de 2,13 s con `ef_dora`, idioma `es`, CPU. [Código y versiones de modelos](https://github.com/thewh1teagle/kokoro-onnx) |
| Supertonic 3 | Ejemplo oficial clonado y operativo con el modelo archivado. Código MIT y pesos OpenRAIL-M | WAV español de 3,13 s con M1, CPU. [Código](https://github.com/supertone-inc/supertonic) · [Modelo archivado](https://huggingface.co/supertone-oss-archive/supertonic-3) |
| Faster Whisper | 1.2.1, instalado. MIT. PyAV fijado en 16.1.0 | Transcribió el audio local en español y generó un SRT con marcas de tiempo. [Código](https://github.com/SYSTRAN/faster-whisper) |
| Rhubarb Lip Sync | 1.14.0, binario oficial instalado. MIT | Produjo 47 indicaciones de boca en JSON con el reconocedor fonético. [Código y versión](https://github.com/DanielSWolf/rhubarb-lip-sync/releases/tag/v1.14.0) |
| GL Transitions | 3.4.0, instalado. MIT | JavaScript cargó 339 transiciones y comprobó el shader Fade. La ejecución gráfica del shader GL queda pendiente. [Código](https://github.com/gl-transitions/gl-transitions) |
| Scrapling | 0.5.2, instalado. BSD-3-Clause | Extrajo el título de HTML sintético con un selector CSS. [Código](https://github.com/D4Vinci/Scrapling) |
| OpenCV | 5.1.0.95, rueda headless instalada | Leyó el PNG de Sharp y verificó sus dimensiones y canales. [Distribución Python](https://github.com/opencv/opencv-python) |
| MoviePy | 2.2.1, instalado. MIT | Renderizó y volvió a abrir un MP4, comprobando tamaño y duración. [Código](https://github.com/Zulko/moviepy) |
| Sharp | 0.35.6, instalado. Apache-2.0 | Generó un PNG válido de 24×24. [Código](https://github.com/lovell/sharp) |
| PyTorch | 2.15.0+cpu, instalado en entorno independiente | Verificó multiplicación de matrices y conversión con NumPy. [Código](https://github.com/pytorch/pytorch) |
| NumPy y SciPy | 2.3.5 y 1.17.0, preexistentes | Importación y determinante en cálculo numérico. [NumPy](https://github.com/numpy/numpy) · [SciPy](https://github.com/scipy/scipy) |
| Playwright y Chromium | 1.62.0 en Python y Chromium 156, preexistentes | Playwright local intentó arrancar con sandbox y abortó por la configuración del helper SUID. El Chrome gestionado sí navegó hasta la web sintética y confirmó el resultado de pulsar el botón. [Playwright](https://github.com/microsoft/playwright) |
| jsdom | 31.0.1, instalado. MIT | Validó el título y el evento del botón de la misma web en DOM simulado. [Código](https://github.com/jsdom/jsdom) |
| Python, Node.js, npm y Git | 3.12.14, 24.22.3, 11.19.1 y 2.56.1, preexistentes | Usados para ejecutar las pruebas, instalar dependencias y clonar repositorios. |
| Manim Community | 0.22.1, evaluado. MIT | Instalación bloqueada por falta de una rueda compatible de ManimPango y de cabeceras Cairo/Pango en la imagen. Se verificó FFmpeg y MoviePy como alternativas de animación. [Código](https://github.com/ManimCommunity/manim) |
| Claude Video Toolkit | Candidato Agent Video Toolkit, clonado. MIT | Instalé su skill FFmpeg. La suite completa queda pendiente de confirmar la identidad contra la exportación y validar su flujo con presupuesto cero. [Código](https://github.com/digitalsamba/agent-video-toolkit) |
| Social Media Skills | Clonado. MIT | Selección instalada de guion de Reels, ganchos y matriz de contenido. El flujo desde una URL de Instagram depende de Apify y Gemini. Se admite material ya aportado para el guion. [Código](https://github.com/charlie947/social-media-skills) |

## Skills

Se instalaron 30 skills de proyecto. El archivo `skills-instaladas.txt` contiene la lista exacta. La CLI Skills 1.9.1 confirmó el ámbito Codex. Ejecuté Find Skills con búsquedas de edición de vídeo, redes, SEO, MATLAB y análisis de datos. El catálogo no devolvió resultados en esas consultas, por lo que completé la selección mediante GitHub.

- Vercel: Find Skills, React Best Practices y Web Design Guidelines. [CLI y Find Skills](https://github.com/vercel-labs/skills) · [Agent Skills](https://github.com/vercel-labs/agent-skills)
- Remotion: las 14 skills oficiales. Se aplicaron los flujos de composición y verificación de render y licencias. [Código](https://github.com/remotion-dev/skills)
- FFmpeg: apliqué sus técnicas de conversión de audio y verificación de vídeo a muestras sintéticas. [Código](https://github.com/digitalsamba/agent-video-toolkit)
- Documentos: DOCX, PPTX, XLSX y PDF. Generé y releí un archivo de cada formato mediante Python. Las rutas avanzadas de conversión y edición visual de estas skills quedan sin probar. [Código](https://github.com/anthropics/skills)
- Marketing: seo-audit, marketing-plan, lead-magnets, offers y pricing. Instalación verificada, sin campañas, API externas ni publicaciones. [Código](https://github.com/coreyhaines31/marketingskills)
- Social: reels-scripting, hook-generator y content-matrix. Instalación verificada. [Código](https://github.com/charlie947/social-media-skills)
- MATLAB y Simulink: descargué el repositorio de MathWorks para revisión. El entorno no trae MATLAB ni Simulink y no se adquirió licencia. Ingeniería de la Energía, automatización de agentes y verificación de información quedan pendientes de una selección de skills específica y verificable. [Repositorio](https://github.com/matlab/agent-skills-playground)

## Comandos de uso

Desde `/workspace/codex-estudio`:

```bash
# Consultar skills y buscar en el catálogo
DISABLE_TELEMETRY=1 node/node_modules/.bin/skills list -a codex
DISABLE_TELEMETRY=1 node/node_modules/.bin/skills find 'captions'

# Regenerar locución, procesarla y transcribirla
printf '%s\n' 'Hola, esta es una prueba de locución en español.' |
  python/.venv/bin/piper -m models/es_ES-sharvard-medium.onnx -f demo/locucion.wav
ffmpeg -i demo/locucion.wav -af 'highpass=f=70,loudnorm=I=-16:LRA=11:TP=-1.5' -ar 16000 -ac 1 demo/locucion-procesada.wav
python/.venv/bin/python demo/transcribe.py
bin/Rhubarb-Lip-Sync-1.14.0-Linux/rhubarb -r phonetic -f json -o demo/lip-sync.json demo/locucion-procesada.wav

# Comprobar la web y analizar audio local
node demo/check_web.cjs
node/node_modules/.bin/hyperframes audio --quality=fast --only=loudness,silence --json demo/locucion-procesada.wav

# Preparar y servir el render local de Remotion
cd remotion
mkdir -p web-build
node_modules/.bin/esbuild web-render.jsx --bundle --platform=browser --outfile=web-build/app.js
cp web-render.html web-build/index.html
python3 serve_render.py
```

Para el último paso, abre `http://127.0.0.1:3032/` en Chrome de Cloud y pulsa **Renderizar vídeo**. El resultado se guarda en `demo/remotion.webm`. El renderizador de Node del CLI usa argumentos que desactivan el sandbox de Chromium. Se usó Web Renderer en el navegador existente para conservar la configuración de seguridad.

Los resultados audiovisuales se pueden comprobar con `ffprobe`, y el contenido de cada archivo de prueba está disponible bajo `demo`. El render web es un servidor local de demostración, sin publicación.
