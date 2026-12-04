#!/usr/bin/env python3
"""Gera entregas/apresentacao/roteiro.pdf a partir de roteiro.md (A4 deitado, para caber as tabelas).

Uso: python scripts/gerar_roteiro_pdf.py
Dependências: pandoc e Playwright (Chromium).
"""
import subprocess
from pathlib import Path

from playwright.sync_api import sync_playwright

RAIZ = Path(__file__).resolve().parent.parent
PASTA = RAIZ / "entregas" / "apresentacao"
ORIGEM = PASTA / "roteiro.md"
DESTINO = PASTA / "roteiro.pdf"

ESTILO = """
body { max-width: none !important; padding: 0 !important; margin: 0 !important; hyphens: manual !important; font-family: 'Liberation Sans', Arial, sans-serif; font-size: 10.5pt; color: #23262b; line-height: 1.4; }
h1 { font-size: 18pt; color: #2f6a62; margin: 0 0 6pt; }
h2 { font-size: 13.5pt; color: #2f6a62; margin: 16pt 0 6pt; border-bottom: 1px solid #d8d2c6; padding-bottom: 2pt; }
h3 { font-size: 11.5pt; margin: 12pt 0 4pt; }
table { border-collapse: collapse; width: 100%; margin: 6pt 0 10pt; page-break-inside: auto; }
tr { page-break-inside: avoid; }
th, td { border: 1px solid #d8d2c6; padding: 4pt 6pt; vertical-align: top; text-align: left; }
th { background: #2f6a62; color: #fff; }
code { font-family: 'Liberation Mono', monospace; font-size: 9pt; background: #f3f0ea; padding: 0 2pt; }
blockquote { margin: 6pt 0; padding: 4pt 10pt; border-left: 3px solid #8e5b26; background: #fbfaf7; }
a { color: #2d5f6e; }
"""


def main() -> None:
    html = subprocess.run(
        ["pandoc", str(ORIGEM), "-f", "gfm", "-t", "html5", "-s",
         "--metadata", "title=Roteiro da apresentação", "--metadata", "lang=pt-BR"],
        check=True, capture_output=True, text=True,
    ).stdout
    html = html.replace("</head>", f"<style>{ESTILO}</style></head>")
    # o título já vem do próprio Markdown
    html = html.replace('<header id="title-block-header">', '<header id="title-block-header" style="display:none">')
    with sync_playwright() as p:
        navegador = p.chromium.launch()
        pagina = navegador.new_page()
        pagina.set_content(html, wait_until="load")
        pagina.pdf(path=str(DESTINO), format="A4", landscape=True, print_background=True,
                   margin={"top": "14mm", "bottom": "14mm", "left": "14mm", "right": "14mm"},
                   display_header_footer=True, header_template="<span></span>",
                   footer_template='<div style="font-size:8pt;width:100%;text-align:center;color:#62666c">'
                                   'Museu do Software · Roteiro da apresentação · <span class="pageNumber"></span>/<span class="totalPages"></span></div>')
        navegador.close()
    print("gerado:", DESTINO.relative_to(RAIZ))


if __name__ == "__main__":
    main()
