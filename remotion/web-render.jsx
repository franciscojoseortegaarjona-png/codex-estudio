import {renderMediaOnWeb} from '@remotion/web-renderer';
import {Demo} from './composition';

const button = document.querySelector('button');
const status = document.querySelector('output');

button.addEventListener('click', async () => {
  button.disabled = true;
  status.textContent = 'Renderizando…';
  try {
    const result = await renderMediaOnWeb({
      composition: {id: 'Demo', component: Demo, width: 640, height: 360, fps: 24, durationInFrames: 48},
      container: 'webm',
      videoCodec: 'vp8',
      hardwareAcceleration: 'prefer-software',
      muted: true,
      allowHtmlInCanvas: false,
    });
    const blob = await result.getBlob();
    if (blob.size === 0) throw new Error('El vídeo está vacío');
    const response = await fetch('/video.webm', {method: 'POST', body: blob});
    if (!response.ok) throw new Error('No se pudo guardar el vídeo');
    status.textContent = 'Vídeo guardado';
    document.querySelector('video').src = '/video.webm';
  } catch (error) {
    status.textContent = String(error);
  } finally {
    button.disabled = false;
  }
});
