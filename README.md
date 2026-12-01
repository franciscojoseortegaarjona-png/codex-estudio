# Codex Estudio

Configuración privada y reproducible para vídeo, locución, subtítulos, web y análisis local. El historial de pruebas y las limitaciones del entorno original están en [INFORME.md](INFORME.md).

## Preparación en Codex Cloud

Selecciona este repositorio en Codex y usa su raíz como carpeta de trabajo. El arranque está diseñado para Linux x86-64, Python 3.12 y Node.js 24 con npm. FFmpeg y FFprobe deben estar en el PATH.

```bash
./scripts/setup.sh
./scripts/download-assets.sh
```

El primer script instala las dependencias con versiones fijadas y regenera las skills del proyecto a partir de commits de GitHub. Si necesitas PyTorch CPU, ejecuta `./scripts/setup.sh --torch` con `uv` disponible. El segundo script descarga los modelos y Rhubarb a directorios locales ignorados por Git. Requiere `curl`, `unzip` y unos 700 MB de descargas. Comprueba SHA-256 antes de guardar cada archivo.

## Verificación rápida

```bash
node demo/check_web.cjs
printf '%s\n' 'Hola, esta es una prueba de locución en español.' |
  python/.venv/bin/piper -m models/es_ES-sharvard-medium.onnx -f demo/locucion.wav
ffmpeg -i demo/locucion.wav -af 'highpass=f=70,loudnorm=I=-16:LRA=11:TP=-1.5' -ar 16000 -ac 1 demo/locucion-procesada.wav
python/.venv/bin/python demo/transcribe.py
```

Para Remotion, sigue el bloque de render web de [INFORME.md](INFORME.md) desde la raíz de este repositorio. Los comandos del informe que mencionan `/workspace/codex-estudio` corresponden al entorno original. En este repositorio, los clones de referencia se guardan en `.sources/`.

Mantén fuera de Git las exportaciones de Claude, las credenciales, los modelos, los entornos instalados y los resultados de trabajo.
