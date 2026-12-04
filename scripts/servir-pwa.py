#!/usr/bin/env python3
"""Serve o build de producao do Angular (com o service worker da PWA) e encaminha /api para a API Spring.

Uso (na raiz do repositorio, com a API rodando em :8080):
    cd app && npx ng build && cd ..
    python scripts/servir-pwa.py                    # http://localhost:4300, so neste computador
    python scripts/servir-pwa.py --porta 5000 --api http://localhost:8080
    python scripts/servir-pwa.py --rede --https certificado.pem chave.pem   # HTTPS na rede local (iPhone)

Por que existe: o `ng serve` nao ativa o service worker, entao a instalacao, o cache e o modo offline
so podem ser testados com o build de producao. O service worker so funciona em contexto seguro:
HTTPS ou localhost. Por padrao o servidor atende apenas este computador (127.0.0.1); `--rede` abre
para a rede local (nunca para a internet), e `--https` usa um certificado local (mkcert). O passo a
passo para Android (adb reverse, sem certificado) e iPhone (HTTPS local) esta em docs/mobile-pwa.md.
"""
import argparse
import ssl
import http.server
import mimetypes
import socketserver
import urllib.error
import urllib.request
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
DIST = RAIZ / "app" / "dist" / "app" / "browser"
PREFIXOS_API = ("/api/", "/v3/", "/swagger-ui", "/swagger-claro")
SALTO = {"connection", "keep-alive", "transfer-encoding", "te", "trailer", "upgrade", "proxy-authorization", "proxy-authenticate"}

mimetypes.add_type("application/manifest+json", ".webmanifest")
mimetypes.add_type("text/javascript", ".js")


class Manipulador(http.server.SimpleHTTPRequestHandler):
    api = "http://localhost:8080"

    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=str(DIST), **kwargs)

    def do_GET(self):
        self._rotear()

    def do_HEAD(self):
        self._rotear()

    def do_POST(self):
        self._encaminhar()

    def _rotear(self):
        caminho = self.path.split("?", 1)[0]
        if caminho.startswith(PREFIXOS_API):
            return self._encaminhar()
        arquivo = DIST / caminho.lstrip("/")
        if caminho != "/" and not arquivo.is_file():
            # rota do Angular (ex.: /evento/unix): devolve o index.html e o roteador do app resolve
            self.path = "/index.html"
        return super().do_GET() if self.command == "GET" else super().do_HEAD()

    def end_headers(self):
        # o service worker e o index.html nunca podem ficar presos no cache HTTP, senao a atualizacao trava
        if self.path.split("?", 1)[0] in ("/", "/index.html", "/ngsw-worker.js", "/ngsw.json", "/manifest.webmanifest"):
            self.send_header("Cache-Control", "no-cache")
        super().end_headers()

    def _encaminhar(self):
        tamanho = int(self.headers.get("Content-Length") or 0)
        corpo = self.rfile.read(tamanho) if tamanho else None
        cabecalhos = {k: v for k, v in self.headers.items() if k.lower() not in SALTO | {"host"}}
        pedido = urllib.request.Request(self.api + self.path, data=corpo, headers=cabecalhos, method=self.command)
        try:
            with urllib.request.urlopen(pedido, timeout=30) as resposta:
                self._responder(resposta.status, resposta.getheaders(), resposta.read())
        except urllib.error.HTTPError as erro:
            self._responder(erro.code, erro.headers.items(), erro.read())
        except (urllib.error.URLError, TimeoutError):
            self._responder(502, [("Content-Type", "text/plain; charset=utf-8")], "API fora do ar em {}".format(self.api).encode())

    def _responder(self, status, cabecalhos, corpo):
        self.send_response(status)
        for nome, valor in cabecalhos:
            if nome.lower() not in SALTO | {"content-length"}:
                self.send_header(nome, valor)
        self.send_header("Content-Length", str(len(corpo)))
        super(http.server.SimpleHTTPRequestHandler, self).end_headers()
        if self.command != "HEAD":
            self.wfile.write(corpo)


class Servidor(socketserver.ThreadingMixIn, http.server.HTTPServer):
    daemon_threads = True
    allow_reuse_address = True


def main():
    args = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    args.add_argument("--porta", type=int, default=4300)
    args.add_argument("--api", default="http://localhost:8080")
    args.add_argument("--rede", action="store_true", help="atende a rede local (0.0.0.0), e nao so este computador")
    args.add_argument("--https", nargs=2, metavar=("CERTIFICADO", "CHAVE"), help="arquivos .pem gerados pelo mkcert")
    opcoes = args.parse_args()
    if not (DIST / "index.html").is_file():
        raise SystemExit(f"Build nao encontrado em {DIST}. Rode antes: cd app && npx ng build")
    Manipulador.api = opcoes.api.rstrip("/")
    endereco = "0.0.0.0" if opcoes.rede else "127.0.0.1"
    with Servidor((endereco, opcoes.porta), Manipulador) as servidor:
        esquema = "http"
        if opcoes.https:
            contexto = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
            contexto.load_cert_chain(opcoes.https[0], opcoes.https[1])
            servidor.socket = contexto.wrap_socket(servidor.socket, server_side=True)
            esquema = "https"
        alcance = "rede local" if opcoes.rede else "somente este computador"
        print(f"Museu do Software (PWA) em {esquema}://localhost:{opcoes.porta} ({alcance})  |  API: {Manipulador.api}")
        print("Ctrl+C para parar.")
        try:
            servidor.serve_forever()
        except KeyboardInterrupt:
            pass


if __name__ == "__main__":
    main()
