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
