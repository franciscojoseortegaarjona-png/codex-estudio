from pathlib import Path
from faster_whisper import WhisperModel

root = Path(__file__).resolve().parents[1]
model = WhisperModel(str(root / "models/whisper-tiny"), device="cpu", compute_type="int8", cpu_threads=2, local_files_only=True)
segments, info = model.transcribe(str(root / "demo/locucion-procesada.wav"), language="es", beam_size=3)

def timestamp(seconds):
    total = round(seconds * 1000)
    minutes, remainder = divmod(total, 60000)
    hours, minutes = divmod(minutes, 60)
    seconds, milliseconds = divmod(remainder, 1000)
    return f"{hours:02}:{minutes:02}:{seconds:02},{milliseconds:03}"

captions = list(segments)
assert captions and all(segment.end > segment.start for segment in captions)
srt = "\n".join(
    f"{index}\n{timestamp(segment.start)} --> {timestamp(segment.end)}\n{segment.text.strip()}\n"
    for index, segment in enumerate(captions, start=1)
)
(root / "demo/subtitulos.srt").write_text(srt, encoding="utf-8")
print(info.language, srt)
