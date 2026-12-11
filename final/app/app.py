from http.server import BaseHTTPRequestHandler, HTTPServer
import os

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/healthz":
            self.send_response(200)
            self.send_header("Content-Type", "text/plain")
            self.end_headers()
            self.wfile.write(b"healthy\n")
            return

        if self.path != "/":
            self.send_error(404)
            return

        message = (
            f"IA462 Hardened Container is running!\n"
            f"Process User ID: {os.getuid()}\n"
        )

        self.send_response(200)
        self.send_header("Content-Type", "text/plain")
        self.end_headers()
        self.wfile.write(message.encode())

server = HTTPServer(("0.0.0.0", 8080), Handler)
print("Server listening on port 8080", flush=True)
server.serve_forever()
