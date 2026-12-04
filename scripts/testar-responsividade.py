#!/usr/bin/env python3
"""Testa a responsividade de todas as paginas nas larguras de referencia, com Playwright.

Uso (com a API e o Angular no ar):
    python scripts/testar-responsividade.py http://localhost:4200

Larguras: 320, 375, 390 e 430 px (celulares), 768 px (tablet), 1024 px (notebook) e 1440 px (desktop).
Em cada largura abre as paginas gerais e todos os verbetes e confere:
  * ausencia de rolagem horizontal involuntaria (scrollWidth maior que a largura da janela);
  * nas larguras com toque (ate 1024 px), alvos de toque com pelo menos 44 x 44 px (WCAG 2.5.5);
    campos de marcar dentro de um rotulo maior nao contam, porque o rotulo inteiro recebe o toque;
  * no celular (ate 430 px), barra de navegacao inferior visivel e cabecalho numa linha so.
E emulacao no Chromium, nao teste em aparelho fisico.
"""
import json
import struct
import sys
import urllib.request
import zlib

from playwright.sync_api import sync_playwright

sys.stdout.reconfigure(encoding="utf-8")
B = next((a for a in sys.argv[1:] if a.startswith("http")), "http://localhost:4200").rstrip("/")
LARGURAS = [320, 375, 390, 430, 768, 1024, 1440]
def png_liso(largura, altura, cor=(90, 120, 140)):
    """PNG de uma cor so, gerado na hora: substitui as fotos externas sem depender de rede."""
    def bloco(tipo, dados):
        return struct.pack(">I", len(dados)) + tipo + dados + struct.pack(">I", zlib.crc32(tipo + dados) & 0xFFFFFFFF)
    linhas = b"".join(b"\x00" + bytes(cor) * largura for _ in range(altura))
    return (b"\x89PNG\r\n\x1a\n" + bloco(b"IHDR", struct.pack(">IIBBBBB", largura, altura, 8, 2, 0, 0, 0))
            + bloco(b"IDAT", zlib.compress(linhas, 9)) + bloco(b"IEND", b""))


# 1600 x 900 px, proporcao de foto: a figura ocupa o espaco que ocuparia com a imagem real
IMAGEM = png_liso(1600, 900)
api = lambda caminho: json.load(urllib.request.urlopen(B + "/api" + caminho))

eventos = [e["slug"] for e in api("/eventos")]
personagem = api("/personagens")[0]["slug"]
tecnologia = api("/tecnologias")[0]["slug"]
exposicao = api("/exposicoes")[0]["slug"]
paginas = ["/", "/linha-do-tempo", "/linha-do-tempo?brasil=1", "/periodo/fundacao", "/exposicoes", f"/exposicao/{exposicao}",
           "/personagens", f"/personagem/{personagem}", "/tecnologias", f"/tecnologia/{tecnologia}", "/busca?q=unix",
           "/referencias", "/uso", "/sobre", "/nao-existe"] + [f"/evento/{s}" for s in eventos]

MEDIR = """(toque) => {
  const largura = document.documentElement.clientWidth;
  const rolagem = document.documentElement.scrollWidth - largura;
  const pequenos = !toque ? [] : [...document.querySelectorAll('a, button, [role=button], input, select, summary')]
    .filter((e) => {
      const r = e.getBoundingClientRect();
      if (!r.width || !r.height || getComputedStyle(e).display === 'inline') return false;
      if (e.matches('input[type=checkbox], input[type=radio]') && e.closest('label')?.getBoundingClientRect().height >= 44) return false;
      return r.width < 44 || r.height < 44;
    })
    .map((e) => (e.textContent || e.getAttribute('aria-label') || e.tagName).trim().slice(0, 30));
  const barra = document.querySelector('app-barra-app nav');
  const topo = document.querySelector('.topo-interno');
  return { rolagem, pequenos, barra: !!barra && getComputedStyle(barra).display !== 'none', alturaTopo: topo?.getBoundingClientRect().height ?? 0 };
}"""

falhas = []
with sync_playwright() as p:
    navegador = p.chromium.launch()
    for largura in LARGURAS:
        toque = largura <= 1024
        ctx = navegador.new_context(viewport={"width": largura, "height": 800}, is_mobile=largura < 768, has_touch=toque,
                                  # sem service worker: as requisicoes dele escapariam da troca de imagens abaixo
                                  service_workers="block")
        ctx.route("**/*", lambda r: r.fulfill(body=IMAGEM, content_type="image/png")
                  if r.request.resource_type == "image" and not r.request.url.startswith(B) else r.continue_())
        guia = ctx.new_page()
        com_rolagem, com_alvos = [], set()
        for caminho in paginas:
            guia.goto(B + caminho)
            guia.wait_for_selector("main h1, main .msg", timeout=10000)
            # imagens "lazy" fora da tela ainda nao tem tamanho: carrega todas antes de medir. A troca para
            # "eager" e refeita a cada verificacao, porque as figuras do texto ampliado entram na pagina
            # depois do titulo; sem isso, uma figura que chegasse depois ficava com 2 px de altura
            guia.wait_for_load_state("networkidle")
            try:
                guia.wait_for_function("""() => {
                    document.querySelectorAll('img[loading=lazy]').forEach((i) => (i.loading = 'eager'));
                    return [...document.images].every((i) => i.complete && i.naturalWidth > 0);
                }""", timeout=8000)
                # espera a decodificacao terminar: so "complete" nao garante que a moldura ja tem o tamanho final
                guia.evaluate("Promise.all([...document.images].map((i) => i.decode().catch(() => null)))")
            except Exception:
                pass
            m = guia.evaluate(MEDIR, toque)
            for _ in range(3):
                if m["rolagem"] <= 1 and not m["pequenos"]:
                    break
                # confirma depois de uma pausa: uma imagem ainda decodificando encolhe a moldura por um instante
                # (em maquina lenta uma pausa so nao bastava e gerava falha intermitente nos botoes "Ampliar imagem")
                guia.wait_for_timeout(1500)
                m = guia.evaluate(MEDIR, toque)
            if m["rolagem"] > 1:
                com_rolagem.append(f"{caminho} (+{m['rolagem']}px)")
            com_alvos.update(m["pequenos"])
            if largura <= 430 and caminho == "/":
                if not m["barra"]:
                    falhas.append(f"{largura}px: barra de navegacao inferior ausente")
                if m["alturaTopo"] > 64:
                    falhas.append(f"{largura}px: cabecalho em mais de uma linha ({m['alturaTopo']:.0f}px)")
        ok = not com_rolagem and not com_alvos
        print(f"  {'OK    ' if ok else 'FALHOU'} {largura:>4}px  {len(paginas)} paginas"
              + (f"  rolagem: {', '.join(com_rolagem[:5])}" if com_rolagem else "")
              + (f"  alvos < 44px: {', '.join(sorted(com_alvos)[:6])}" if com_alvos else ""))
        if not ok:
            falhas.append(f"{largura}px")
        ctx.close()
    navegador.close()

print(f"\n{'0 falhas' if not falhas else str(len(falhas)) + ' falha(s): ' + '; '.join(falhas)}")
sys.exit(1 if falhas else 0)
