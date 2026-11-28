#!/usr/bin/env python3
"""
Revisão automática de acessibilidade com axe-core (regras WCAG 2.0, 2.1 e 2.2, níveis A e AA).

Abre as telas principais nos temas claro e escuro, no computador e no celular, roda o axe-core e
confere a navegação por teclado (a tecla Tab chega aos controles e o foco fica visível).

Não substitui testes com pessoas nem com leitores de tela reais (NVDA, TalkBack, VoiceOver):
ferramentas automáticas encontram só parte dos problemas.

Requisitos: pip install playwright; python -m playwright install chromium; npm i axe-core (em qualquer pasta)
Uso: python scripts/auditar-acessibilidade.py http://localhost:4300 [caminho/do/axe.min.js]
"""
import json
import sys
from pathlib import Path

from playwright.sync_api import sync_playwright

BASE = next((a for a in sys.argv[1:] if a.startswith("http")), "http://localhost:4300").rstrip("/")
AXE = next((a for a in sys.argv[1:] if a.endswith(".js")), None)
if not AXE:
    for c in (Path("app/node_modules/axe-core/axe.min.js"), Path("node_modules/axe-core/axe.min.js")):
        if c.exists():
            AXE = str(c)
if not AXE or not Path(AXE).exists():
    sys.exit("axe-core não encontrado: rode 'npm i axe-core' e passe o caminho do axe.min.js")

PAGINAS = ["/", "/linha-do-tempo", "/periodo/internet", "/evento/unix", "/evento/pix",
           "/personagens", "/tecnologias", "/exposicoes", "/busca?q=compilador", "/referencias",
           "/uso", "/sobre", "/pagina-que-nao-existe"]
CONTEXTOS = [("computador", 1366, 900, False), ("celular", 390, 844, True)]
TEMAS = ["escuro", "claro"]

TECLADO = """() => {
  const el = document.activeElement;
  if (!el || el === document.body) return null;
  const s = getComputedStyle(el);
  const contorno = s.outlineStyle !== 'none' && parseFloat(s.outlineWidth) > 0;
  const sombra = s.boxShadow && s.boxShadow !== 'none';
  const nome = (el.getAttribute('aria-label') || el.textContent || el.getAttribute('title') || '').trim().slice(0, 40);
  return { tag: el.tagName.toLowerCase(), nome, visivel: contorno || sombra };
}"""


def main():
    js = Path(AXE).read_text(encoding="utf-8")
    violacoes, teclado = {}, []
    with sync_playwright() as p:
        nav = p.chromium.launch()
        for ctx_nome, w, h, toque in CONTEXTOS:
            for tema in TEMAS:
                ctx = nav.new_context(viewport={"width": w, "height": h}, is_mobile=toque, has_touch=toque,
                                      service_workers="block")
                ctx.add_init_script(f"try {{ localStorage.setItem('museu.tema', '{tema}') }} catch (e) {{}}")
                pg = ctx.new_page()
                for caminho in PAGINAS:
                    pg.goto(BASE + caminho)
                    pg.wait_for_selector("main h1, main .msg", timeout=15000)
                    pg.wait_for_timeout(400)
                    pg.add_script_tag(content=js)
                    r = pg.evaluate("""async () => (await axe.run(document, {
                        runOnly: { type: 'tag', values: ['wcag2a', 'wcag2aa', 'wcag21a', 'wcag21aa', 'wcag22aa'] },
                        resultTypes: ['violations'] })).violations.map(v => ({
                          id: v.id, impacto: v.impact, ajuda: v.help,
                          alvos: v.nodes.slice(0, 3).map(n => n.target.join(' ')), qtd: v.nodes.length }))""")
                    for v in r:
                        k = v["id"]
                        reg = violacoes.setdefault(k, {"impacto": v["impacto"], "ajuda": v["ajuda"], "ocorrencias": []})
                        reg["ocorrencias"].append({"pagina": caminho, "contexto": f"{ctx_nome}/{tema}",
                                                   "elementos": v["qtd"], "exemplos": v["alvos"]})
                    if ctx_nome == "computador" and tema == "escuro":
                        pg.evaluate("window.scrollTo(0,0)")
                        sem_foco = []
                        for _ in range(12):
                            pg.keyboard.press("Tab")
                            f = pg.evaluate(TECLADO)
                            if f and not f["visivel"]:
                                sem_foco.append(f)
                        teclado.append({"pagina": caminho, "sem_foco_visivel": sem_foco})
                ctx.close()
        nav.close()
    saida = {"base": BASE, "violacoes": violacoes, "teclado": teclado}
    Path("auditoria-acessibilidade.json").write_text(json.dumps(saida, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"Regras violadas: {len(violacoes)}")
    for k, v in sorted(violacoes.items(), key=lambda x: x[0]):
        paginas = sorted({o['pagina'] for o in v['ocorrencias']})
        contextos = sorted({o['contexto'] for o in v['ocorrencias']})
        print(f"- {k} [{v['impacto']}] {v['ajuda']}\n    páginas: {', '.join(paginas)}\n    contextos: {', '.join(contextos)}"
              f"\n    exemplo: {v['ocorrencias'][0]['exemplos'][:2]}")
    problemas = [t for t in teclado if t["sem_foco_visivel"]]
    print(f"Foco sem destaque visível (12 primeiros Tab por página, computador/escuro): {len(problemas)} página(s)")
    for t in problemas:
        print("   ", t["pagina"], t["sem_foco_visivel"][:3])
    sys.exit(1 if violacoes or problemas else 0)


if __name__ == "__main__":
    main()
