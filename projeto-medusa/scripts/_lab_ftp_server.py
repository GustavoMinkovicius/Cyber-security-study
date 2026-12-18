#!/usr/bin/env python3
"""
Servidor FTP de laboratorio (apenas para demonstracao local isolada).
Cria uma conta com credencial fraca para validar o brute force do Medusa
sem depender de uma VM Metasploitable externa.
NAO use em producao.
"""
from pyftpdlib.authorizers import DummyAuthorizer
from pyftpdlib.handlers import FTPHandler
from pyftpdlib.servers import FTPServer
import os

os.makedirs("/tmp/ftp_share", exist_ok=True)

authorizer = DummyAuthorizer()
# Credencial intencionalmente fraca (igual ao padrao do Metasploitable 2)
authorizer.add_user("msfadmin", "msfadmin", "/tmp/ftp_share", perm="elradfmw")

handler = FTPHandler
handler.authorizer = authorizer
handler.banner = "220 (vsFTPd 2.3.4)"  # mesmo banner do Metasploitable 2
handler._auth_failed_timeout = 0  # remove o atraso anti-brute-force (apenas p/ demo rapida)

server = FTPServer(("127.0.0.1", 2121), handler)
server.serve_forever()
