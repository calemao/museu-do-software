#!/usr/bin/env python3
"""Testa a PWA no build de producao: instalabilidade, service worker, cache, modo offline e atualizacao.

Uso (com a API em :8080 e o build servido por scripts/servir-pwa.py em :4300):
    python scripts/testar-pwa.py                    # testes sem alterar nada
    python scripts/testar-pwa.py --atualizacao      # tambem simula uma versao nova (altera app/dist; rode ng build depois)

O teste roda no Chromium do Playwright, em emulacao de celular (390 x 844, toque). Nao substitui o teste
num aparelho fisico: a instalacao real no Android e no iOS fica registrada a parte, em docs/testes.md.
"""
import json
import subprocess
import sys
from pathlib import Path

from playwright.sync_api import sync_playwright

RAIZ = Path(__file__).resolve().parent.parent
B = next((a for a in sys.argv[1:] if a.startswith("http")), "http://localhost:4300").rstrip("/")
ATUALIZACAO = "--atualizacao" in sys.argv
falhas = []


def esperar(pg, seletor, texto="", ms=10000):
    """Espera um elemento (e, se pedido, um trecho de texto nele); sem rede, a pagina demora mais a montar."""
    try:
        pg.wait_for_function(
            "([s, t]) => [...document.querySelectorAll(s)].some(e => e.textContent.includes(t))", arg=[seletor, texto], timeout=ms)
        return True
    except Exception:
        return False


def conferir(ok, descricao):
    print(("  OK     " if ok else "  FALHOU ") + descricao)
    if not ok:
        falhas.append(descricao)


with sync_playwright() as p:
    navegador = p.chromium.launch()
    ctx = navegador.new_context(viewport={"width": 390, "height": 844}, is_mobile=True, has_touch=True, service_workers="allow")
    pg = ctx.new_page()

    print("== Instalacao")
    pg.goto(B + "/")
    pg.wait_for_function("navigator.serviceWorker.getRegistration().then(r => !!(r && r.active))", timeout=45000)
    # a sessao CDP e desligada logo depois: aberta, ela anula a emulacao de "sem conexao" do Playwright
    cdp = ctx.new_cdp_session(pg)
    erros = cdp.send("Page.getInstallabilityErrors").get("installabilityErrors", [])
    cdp.detach()
    conferir(not erros, "criterios de instalacao do Chrome atendidos" + (f" (erros: {erros})" if erros else ""))
    manifest = pg.evaluate("fetch('/manifest.webmanifest').then(r => r.json())")
    conferir(manifest.get("display") == "standalone" and manifest.get("short_name"), "manifest com nome curto e modo standalone")
    tamanhos = {i["sizes"] for i in manifest["icons"]}
    conferir({"192x192", "512x512"} <= tamanhos and any(i.get("purpose") == "maskable" for i in manifest["icons"]),
             "icones de 192 e 512 px, inclusive mascaraveis")
    conferir(pg.locator('link[rel="apple-touch-icon"]').count() == 1, "icone para a Tela de Inicio do iOS")

    print("== Service worker e cache")
    pg.reload()
    pg.wait_for_timeout(1500)
    conferir(pg.evaluate("!!navigator.serviceWorker.controller"), "pagina controlada pelo service worker")
    for rota in ["/linha-do-tempo", "/evento/unix", "/periodo/fundacao"]:
        pg.goto(B + rota)
        pg.wait_for_timeout(1200)

    print("== Sem conexao")
    ctx.set_offline(True)
    pg.goto(B + "/evento/unix")
    conferir(esperar(pg, "h1", "Unix"), "pagina ja visitada abre sem internet")
    conferir(esperar(pg, ".aviso", "Sem conexão"), "aviso discreto de falta de conexao")
    pg.goto(B + "/evento/java")
    conferir(esperar(pg, ".msg.erro", "ainda não foi aberta"), "pagina nunca visitada explica o motivo, sem prometer conteudo")
    pg.goto(B + "/sobre")
    conferir(esperar(pg, "h1"), "a interface do app (shell) abre offline em qualquer rota")
    ctx.set_offline(False)
    conferir(esperar(pg, ".aviso", "restabelecida", 6000), "aviso de conexao restabelecida")

    if ATUALIZACAO:
        print("== Atualizacao")
        dist = RAIZ / "app" / "dist" / "app" / "browser"
        with open(dist / "index.html", "a", encoding="utf-8") as f:
            f.write("\n<!-- versao de teste -->\n")
        subprocess.run([str(RAIZ / "app" / "node_modules" / ".bin" / ("ngsw-config.cmd" if sys.platform == "win32" else "ngsw-config")),
                        "dist/app/browser", "ngsw-config.json", "/"], check=True, cwd=RAIZ / "app", capture_output=True)
        pg.evaluate("document.dispatchEvent(new Event('visibilitychange'))")
        try:
            pg.wait_for_selector(".aviso .acao", timeout=20000)
            conferir(True, "versao nova detectada e oferecida ao visitante")
            pg.locator(".aviso .acao").click()
            pg.wait_for_timeout(2500)
            conferir(pg.locator("h1").count() > 0, "app recarregado na versao nova")
        except Exception:
            conferir(False, "versao nova detectada e oferecida ao visitante")
        print("  (rode 'cd app && npx ng build' para desfazer a versao de teste)")

    navegador.close()

print(f"\n{'0 falhas' if not falhas else str(len(falhas)) + ' falha(s)'}")
sys.exit(1 if falhas else 0)
