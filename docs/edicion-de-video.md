# Edición de vídeo

## Preparar el montaje

- Define la idea que debe entender el espectador, el público, el destino, la duración aproximada y la acción final cuando corresponda. Si falta un dato que permite una decisión reversible, usa un supuesto explícito.
- Conserva los originales. Inventaría los medios y comprueba resolución, fps, rotación, canales, frecuencia de muestreo y espacio de color. Usa proxies si mejoran la fluidez y vuelve a los originales para exportar.
- Crea una primera versión con selección de tomas, orden de ideas y cortes. Usa el audio como referencia de ritmo cuando domina la narración. Haz que el plano de recurso aclare el mensaje o cubra un corte. Conserva pausas que aporten sentido.
- En piezas cortas, comprueba que los primeros segundos establecen la premisa. En piezas largas, ordena las secuencias por ideas y comprueba la continuidad entre ellas. Usa fundidos o transiciones cuando indiquen un cambio de tiempo, lugar o tono.

## Acabado

- Ajusta exposición, balance de blancos y consistencia entre tomas antes de aplicar un estilo de color. Revisa tonos de piel y detalle en sombras y altas luces. Conserva la gestión de color al combinar HDR y SDR.
- Prioriza la inteligibilidad del diálogo. Automatiza la música bajo la voz, corrige ruido con moderación y mide la sonoridad y picos del archivo final según el destino. Revisa también con auriculares y en un altavoz pequeño cuando estén disponibles.
- Corrige los subtítulos contra el audio. Revisa nombres, cifras, sincronía, cortes de línea, contraste y zonas que tapa la interfaz del destino. Conserva una pista editable y genera una versión incrustada si se necesita.
- Usa Remotion para gráficos animados y composiciones parametrizadas. Usa FFmpeg y FFprobe para transcodificar, procesar audio, medir y revisar entregas. Para piezas con muchas tomas o revisiones, conserva una línea de tiempo o un guion de montaje con códigos de tiempo, según las herramientas disponibles.

## Entrega y revisión

- Exporta según destino. Si se desconoce el destino técnico y se necesita un archivo de revisión, usa MP4 H.264 con AAC y conserva la cadencia del montaje. Para versiones verticales, reencuadra planos y recoloca rótulos.
- Reproduce la exportación completa cuando sea posible. Revisa inicio, cierre, cuadros negros accidentales, cortes de audio, sincronía, legibilidad y encuadre. Comprueba con FFprobe resolución, fps, duración, códecs y pistas. Indica qué revisiones se hicieron y cuáles requieren reproducción visual o escucha.
- Entrega versiones identificables, proyecto o código editable cuando exista y las pistas solicitadas. Guarda el feedback validado como preferencia del proyecto. Generaliza una preferencia a otros proyectos solo cuando el usuario indique que es habitual.

## Reels a partir de una toma en bruto

1. **Transcribe y selecciona.** Localiza falsos arranques, repeticiones y pausas largas. Conserva la toma más clara de cada frase y deja respirar las ideas. Usa las marcas de silencio como candidatos a corte y confirma los empalmes con el audio.
2. **Cierra el corte antes de animar.** Mantén los tramos elegidos con sus tiempos de origen. Recalcula la sincronía de los subtítulos y los gráficos cada vez que cambie el montaje.
3. **Da énfasis según lo que se dice.** Divide los subtítulos en bloques legibles y destaca la palabra que lleva la idea. Haz entrar cifras, listas y llamadas a la acción con su frase. Reserva los acercamientos y las curvas con rebote para momentos que ganen énfasis. Usa las referencias para estudiar ritmo, composición y movimiento.
4. **Revisa en vertical.** Para Reels, TikTok y Shorts, usa 9:16 y 1080 × 1920 como referencia de entrega. Mantén cara y rótulos fuera de las zonas cubiertas por la interfaz. Usa 60 fps si el material y el encargo lo justifican.
5. **Haz tres revisiones.** Revisa primero cortes y palabras truncadas, después encuadre, sincronía y gráficos y, por último, audio y exportación. Si eliges −14 LUFS como objetivo para redes, mide el archivo final y revisa también los picos. Incluye SRT editable y, cuando se soliciten, portada y textos de publicación.

Referencia del flujo por pasadas: [Edita tus Reels con Codex, Viegas Estudio](https://viegasestudio.com/recursos-gratis/r-0ac2925d/guias/reels-codex/).

## Vídeos que empiezan sin metraje

- Empieza por el material que tengas: un guion, una voz, fotografías propias o un brief. Define duración, formato, tono y número de planos. Si el producto debe reconocerse con precisión, usa varias fotos propias y comprueba logotipo, color y envase en el montaje.
- Convierte el brief en un plan de planos con duración, encuadre, movimiento y audio previsto. Para una locución, ajusta los cambios de plano a sus ideas y pausas. Compón con recursos disponibles y gráficos animados en Remotion. Mezcla voz, música y efectos por separado.
- Guarda el montaje base. En cada revisión cambia el plano, la pista o el gráfico indicado. Para sacar variantes vertical, horizontal o cuadrada, revisa el encuadre y los rótulos en cada formato.

Referencia para el brief y la revisión por planos: [Cómo crear vídeos con Codex, Pexo](https://pexo.ai/es/blog/how-to-make-videos-with-openai-codex-8578).

## Producción completa a partir de una idea

- Cuando el enfoque esté abierto, considera hasta tres ángulos de guion y elige según público, objetivo y material disponible. Si hay una pieza de referencia accesible, identifica su estructura y ritmo para desarrollar un guion propio.
- Antes de renderizar, anota por escena la voz, el plano previsto y el recurso que falta. Prioriza las tomas propias y los archivos con licencia compatible. Registra el enlace, la licencia y la atribución de cada recurso externo, incluida la música.
- Para un encargo de 0 €, combina locución local, metraje disponible y composición en Remotion. En la primera revisión comprueba que cada plano ayuda a entender la narración. Después verifica la licencia de los recursos, la sincronía y la exportación antes de entregar.

Referencia de producción de principio a fin: [OpenMontage](https://github.com/OpenMontageInc/OpenMontage).

## Continuidad de audio y legibilidad en móvil

- Prueba un corte en J cuando la voz o el ambiente del plano siguiente puedan anticipar el cambio. Usa un corte en L para mantener una explicación mientras entra un plano de recurso o una reacción. Ajusta el desfase escuchando el empalme y comprueba que la palabra inicial quede completa. [Cortes en J y L, Adobe](https://helpx.adobe.com/ca/premiere/desktop/edit-projects/trim-clips/perform-j-cuts-and-l-cuts.html)
- Ajusta los subtítulos al tiempo del audio en el montaje, incluso si la frase empieza debajo del plano anterior. Corrige a mano la transcripción automática. Si el sonido aporta información, describe también el efecto o identifica a quien habla cuando la imagen no lo aclare. [Subtítulos accesibles, W3C](https://www.w3.org/WAI/WCAG22/Understanding/captions-prerecorded)
- Revisa el vertical con la interfaz y el texto de publicación previstos para el destino. La zona útil depende de dónde aparezcan botones, descripciones y elementos interactivos. Comprueba en una pantalla pequeña que todo lo esencial se pueda leer y que los rótulos no compitan entre sí. [Especificaciones de anuncios en el feed, TikTok](https://ads.tiktok.com/resources/help/article/tiktok-auction-in-feed-ads?lang=en)

## Mezcla de voz y música

- Conserva las pistas separadas. Equilibra primero el diálogo y después añade la música por debajo. Si el nivel musical fijo invade palabras o deja huecos, usa automatización o un compresor de cadena lateral activado por la voz. Ajusta la recuperación en torno a las pausas de frase para que el fondo no suba entre sílabas. [Atenuación automática, Adobe](https://helpx.adobe.com/premiere/desktop/add-audio-effects/adjust-volume-and-levels/automatically-duck-audio.html) · [Filtros de audio de FFmpeg](https://ffmpeg.org/ffmpeg-filters.html#sidechaincompress)
- Compara la mezcla con y sin música a una sonoridad similar. Evalúa inteligibilidad, entradas, salidas y la sensación de bombeo. Mide sonoridad integrada y pico verdadero en el archivo final codificado. El reel de práctica usa −16 LUFS como objetivo propio. Para un encargo de emisión, sigue las especificaciones del destino, como −23 LUFS si se exige EBU R 128. [EBU R 128](https://tech.ebu.ch/publications/r128)

## Detección de negro accidental

- En la exportación final, usa `ffmpeg -hide_banner -i entrada.mp4 -vf 'blackdetect=d=0:pix_th=0.10:pic_th=0.98' -an -f null -` para localizar incluso un solo fotograma casi negro. El filtro informa de intervalos candidatos en segundos.
- Comprueba cada aviso con el fotograma anterior y el siguiente. Un negro dentro de un empalme puede revelar un hueco. Los fundidos, las escenas oscuras y los cierres a negro se valoran según la intención del montaje. [Filtro blackdetect, FFmpeg](https://ffmpeg.org/ffmpeg-filters.html#blackdetect_002c-blackdetect_005fvulkan)

## Detección de imagen congelada

- Para localizar pausas visuales breves en una exportación, prueba `ffmpeg -hide_banner -i entrada.mp4 -vf 'freezedetect=n=-60dB:d=0.4' -an -f null -`. El filtro señala tramos con poca diferencia entre fotogramas. Ajusta los 0,4 s y la tolerancia según el ritmo y el movimiento de la pieza.
- Comprueba los avisos contra el montaje. Un título estático, un plano casi inmóvil o una animación lenta también pueden activarlos. Si el aviso llega al final del archivo, puede aparecer solo el inicio. En ese caso, comprueba la duración y los últimos fotogramas con FFprobe. [Filtro freezedetect, FFmpeg](https://ffmpeg.org/ffmpeg-filters.html#freezedetect)

## Detección de cortes de audio por canal

- Para localizar huecos breves en el audio codificado, prueba `ffmpeg -hide_banner -i entrada.mp4 -vn -af 'silencedetect=n=-55dB:d=0.12:m=1' -f null -`. Ajusta el umbral y la duración al ruido y al ritmo del material. La opción `m=1` comprueba cada canal y puede detectar un canal silenciado mientras el otro sigue sonando.
- Escucha antes, durante y después de cada aviso. Contrasta el máster con las pistas de origen: una pausa intencional también se detecta y la música puede ocultar un corte de voz si solo se analiza la mezcla. [Filtro silencedetect, FFmpeg](https://ffmpeg.org/ffmpeg-filters.html#silencedetect)

## Verificación de sincronía audiovisual

- Si sospechas que una cadena de exportación, conversión o captura desplaza el audio, pasa por ella una referencia con destellos y pitidos simultáneos. Genera una muestra con `ffmpeg -f lavfi -i 'avsynctest=s=320x180:fr=30:sr=48000:p=1:d=4[out0][out1]' -c:v libx264 -c:a aac referencia.mp4`.
- En el archivo de salida, compara el tiempo del fotograma del destello con el inicio del pitido en la forma de onda. Un resultado positivo al restar destello de pitido indica que el audio llega tarde. Mide al principio y al final de la cadena. Si el desfase cambia a lo largo del vídeo, investiga la deriva antes de aplicar un desplazamiento fijo. Para metraje real, usa eventos visibles y audibles como una claqueta o una palmada. [Fuente avsynctest, FFmpeg](https://ffmpeg.org/ffmpeg-filters.html#avsynctest)
