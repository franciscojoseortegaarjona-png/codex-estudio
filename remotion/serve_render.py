from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

root = Path(__file__).resolve().parent
output = root.parent / "demo" / "remotion.webm"

class Handler(SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=str(root / "web-build"), **kwargs)

    def do_GET(self):
        if self.path == "/video.webm" and output.exists():
            video = output.read_bytes()
            self.send_response(200)
            self.send_header("Content-Type", "video/webm")
            self.send_header("Content-Length", str(len(video)))
            self.end_headers()
            self.wfile.write(video)
            return
        super().do_GET()

    def do_POST(self):
        length = int(self.headers.get("Content-Length", "0"))
        if self.path != "/video.webm" or not 0 < length < 10_000_000:
            self.send_error(400)
            return
        content = self.rfile.read(length)
        if len(content) != length or not content.startswith(bytes.fromhex("1a45dfa3")):
            self.send_error(400)
            return
        temporary = output.with_suffix(".tmp")
        temporary.write_bytes(content)
        temporary.replace(output)
        self.send_response(201)
        self.end_headers()

ThreadingHTTPServer(("127.0.0.1", 3032), Handler).serve_forever()
