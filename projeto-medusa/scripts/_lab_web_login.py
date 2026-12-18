#!/usr/bin/env python3
"""
App web de laboratorio que imita o formulario de login do DVWA.
Apenas para demonstracao local isolada. Credencial valida: admin / password
(igual ao padrao do DVWA). NAO use em producao.
"""
from http.server import BaseHTTPRequestHandler, HTTPServer
from urllib.parse import parse_qs

FORM = (
    "<html><body><h2>DVWA-like Login</h2>"
    "<form method='POST' action='/login.php'>"
    "Username: <input name='username'><br>"
    "Password: <input type='password' name='password'><br>"
    "<input type='submit' name='Login' value='Login'>"
    "</form>{msg}</body></html>"
)

class H(BaseHTTPRequestHandler):
    def log_message(self, *a):  # log enxuto
        print("%s - %s" % (self.address_string(), a[0] % a[1:]))

    def do_GET(self):
        self.send_response(200)
        self.send_header("Content-Type", "text/html")
        self.end_headers()
        self.wfile.write(FORM.format(msg="").encode())

    def do_POST(self):
        length = int(self.headers.get("Content-Length", 0))
        data = parse_qs(self.rfile.read(length).decode())
        user = data.get("username", [""])[0]
        pwd = data.get("password", [""])[0]
        if user == "admin" and pwd == "password":
            body = FORM.format(msg="<p>Welcome to the password protected area admin</p>")
        else:
            body = FORM.format(msg="<p>Login failed</p>")
        self.send_response(200)
        self.send_header("Content-Type", "text/html")
        self.end_headers()
        self.wfile.write(body.encode())

HTTPServer(("127.0.0.1", 8080), H).serve_forever()
