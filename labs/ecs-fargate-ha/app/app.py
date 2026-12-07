import json
import logging
import os
import signal
import sys
from http.server import BaseHTTPRequestHandler, HTTPServer
from typing import Any

# ---------------------------------------------------------------------------
# Configuration
# ---------------------------------------------------------------------------
VERSION  = os.environ.get("APP_VERSION", "1.0.0")
ENV      = os.environ.get("APP_ENV", "prod")
PORT     = int(os.environ.get("APP_PORT", "8080"))

# ---------------------------------------------------------------------------
# Structured JSON logging
# ---------------------------------------------------------------------------
logging.basicConfig(
    level=logging.INFO,
    format='{"time": "%(asctime)s", "level": "%(levelname)s", "msg": %(message)s}',
    datefmt="%Y-%m-%dT%H:%M:%SZ",
    stream=sys.stdout,
)
log = logging.getLogger("bia")


# ---------------------------------------------------------------------------
# Request handler
# ---------------------------------------------------------------------------
class Handler(BaseHTTPRequestHandler):
    """Minimal HTTP handler with health check and version endpoints."""

    def do_GET(self) -> None:  # noqa: N802
        route = self.path.split("?")[0]  # ignore query string

        if route == "/healthz":
            self._json({"status": "ok"}, status=200)

        elif route == "/api/versao":
            self._json({"versao": VERSION, "ambiente": ENV}, status=200)

        elif route == "/":
            self._text("BIA — Alta Disponibilidade", status=200)

        else:
            self._json({"error": "not found"}, status=404)

    # ------------------------------------------------------------------
    def _json(self, data: Any, *, status: int) -> None:
        body = json.dumps(data).encode()
        self._respond(body, content_type="application/json", status=status)

    def _text(self, text: str, *, status: int) -> None:
        self._respond(text.encode(), content_type="text/plain", status=status)

    def _respond(self, body: bytes, *, content_type: str, status: int) -> None:
        self.send_response(status)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(body)))
        self.send_header("X-Content-Type-Options", "nosniff")
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, fmt: str, *args: Any) -> None:  # noqa: N802
        log.info('"method": "%s", "path": "%s", "status": "%s"',
                 self.command, self.path, args[1] if len(args) > 1 else "-")


# ---------------------------------------------------------------------------
# Graceful shutdown — captures SIGTERM sent by ECS/Fargate
# ---------------------------------------------------------------------------
_server: HTTPServer | None = None


def _handle_sigterm(signum: int, frame: Any) -> None:
    log.info('"event": "shutdown", "signal": "SIGTERM"')
    if _server:
        _server.shutdown()
    sys.exit(0)


signal.signal(signal.SIGTERM, _handle_sigterm)
signal.signal(signal.SIGINT, _handle_sigterm)


# ---------------------------------------------------------------------------
# Entrypoint
# ---------------------------------------------------------------------------
if __name__ == "__main__":
    _server = HTTPServer(("0.0.0.0", PORT), Handler)  # noqa: S104
    log.info('"event": "start", "port": %d, "version": "%s", "env": "%s"',
             PORT, VERSION, ENV)
    _server.serve_forever()
