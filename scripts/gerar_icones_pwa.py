#!/usr/bin/env python3
"""Gera os icones da PWA a partir da marca do museu (chaves com cursor), com Playwright.

Uso: python scripts/gerar_icones_pwa.py
Saida: app/public/icons/ (icon-*.png, maskable-*.png, apple-touch-icon.png, favicon-32.png e icon.svg)
e app/public/favicon.ico (se o Pillow estiver instalado).

A marca e a mesma do cabecalho: "{", um cursor ambar e "}" na fonte JetBrains Mono, em verde-agua,
dentro de um quadro de cantos arredondados, sobre o fundo escuro do museu.
Os icones "maskable" deixam a marca dentro da zona segura (80% central), como pede o Android.
"""
import base64
from pathlib import Path

from playwright.sync_api import sync_playwright

RAIZ = Path(__file__).resolve().parent.parent
FONTE = RAIZ / "app" / "public" / "fonts" / "jetbrains-mono-latin-wght-normal.woff2"
SAIDA = RAIZ / "app" / "public" / "icons"

FUNDO = "#0a0e13"
ACENTO = "#65dcc5"
HISTORIA = "#ffb86b"

# embutida como dado: uma pagina gerada em memoria nao pode ler arquivos locais
FONTE_B64 = base64.b64encode(FONTE.read_bytes()).decode("ascii")

TAMANHOS = [72, 96, 128, 144, 152, 192, 384, 512]
MASCARAVEIS = [192, 512]


def pagina(lado: int, escala_marca: float, arredondar: bool) -> str:
    """HTML de um quadrado com a marca centralizada; escala_marca e a fracao do lado ocupada pela moldura."""
    moldura = lado * escala_marca
    return f"""<!doctype html><html><head><style>
@font-face {{ font-family: 'Mono'; src: url('data:font/woff2;base64,{FONTE_B64}') format('woff2'); font-weight: 100 800; }}
html, body {{ margin: 0; background: transparent; }}
.icone {{ width: {lado}px; height: {lado}px; display: grid; place-items: center; background: {FUNDO};
  border-radius: {lado * 0.22 if arredondar else 0}px; }}
.marca {{ width: {moldura}px; height: {moldura * 0.62}px; box-sizing: border-box; display: flex; align-items: center;
  justify-content: center; gap: {moldura * 0.03}px; border: {max(2, moldura * 0.035)}px solid {ACENTO};
  border-radius: {moldura * 0.16}px; font-family: 'Mono'; font-weight: 800; font-size: {moldura * 0.36}px;
  color: {ACENTO}; line-height: 1; }}
.marca i {{ display: block; width: {moldura * 0.11}px; height: {moldura * 0.27}px; background: {HISTORIA}; }}
</style></head><body><div class="icone"><div class="marca">{{<i></i>}}</div></div></body></html>"""


def main() -> None:
    SAIDA.mkdir(parents=True, exist_ok=True)
    with sync_playwright() as p:
        navegador = p.chromium.launch()
        guia = navegador.new_page(device_scale_factor=1)

        def gravar(nome: str, lado: int, escala: float, arredondar: bool, transparente: bool) -> None:
            guia.set_viewport_size({"width": lado, "height": lado})
            guia.set_content(pagina(lado, escala, arredondar))
            guia.evaluate("document.fonts.ready")
            guia.locator(".icone").screenshot(path=str(SAIDA / nome), omit_background=transparente)

        for lado in TAMANHOS:
            gravar(f"icon-{lado}.png", lado, 0.74, True, True)
        for lado in MASCARAVEIS:
            # zona segura do Android: a marca cabe no circulo central de 80%
            gravar(f"maskable-{lado}.png", lado, 0.58, False, False)
        gravar("apple-touch-icon.png", 180, 0.68, False, False)  # o iOS arredonda sozinho
        gravar("favicon-32.png", 32, 0.9, True, True)
        navegador.close()

    (SAIDA / "icon.svg").write_text(
        f"""<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64">
<rect width="64" height="64" rx="14" fill="{FUNDO}"/>
<rect x="9" y="19" width="46" height="26" rx="6" fill="none" stroke="{ACENTO}" stroke-width="2.5"/>
<text x="21" y="38.5" font-family="'JetBrains Mono', ui-monospace, monospace" font-weight="800" font-size="17"
 fill="{ACENTO}" text-anchor="middle">{{</text>
<rect x="29.5" y="25.5" width="5" height="12" fill="{HISTORIA}"/>
<text x="43" y="38.5" font-family="'JetBrains Mono', ui-monospace, monospace" font-weight="800" font-size="17"
 fill="{ACENTO}" text-anchor="middle">}}</text>
</svg>
""",
        encoding="utf-8",
        newline="\n",
    )
    try:  # favicon.ico do navegador, a partir do PNG de 128 px (precisa do Pillow)
        from PIL import Image

        Image.open(SAIDA / "icon-128.png").save(RAIZ / "app" / "public" / "favicon.ico", sizes=[(16, 16), (32, 32), (48, 48)])
    except ImportError:
        print("Pillow ausente: favicon.ico mantido como estava")
    print(f"icones gerados em {SAIDA.relative_to(RAIZ)}")


if __name__ == "__main__":
    main()
