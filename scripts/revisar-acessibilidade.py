#!/usr/bin/env python3
"""
Revisao complementar de acessibilidade (o que o axe-core nao cobre ou deixa "para revisar").

Para cada tela, no computador e no celular:
- idioma da pagina, um unico h1 e niveis de titulo sem saltos (h2 -> h4);
- marcos de pagina (header, nav, main, footer) e link "pular para o conteudo" funcionando;
- percurso completo com Tab: sem armadilha de foco, sem foco em elemento invisivel e com destaque visivel;
- alvos de toque no celular: minimo de 24 x 24 px (WCAG 2.2, criterio 2.5.8, nivel AA);
- itens de contraste que o axe marcou como "incompletos" (texto sobre imagem ou gradiente), para revisao humana;
- respeito a preferencia por menos movimento (prefers-reduced-motion).

Nao substitui leitor de tela real (NVDA, TalkBack, VoiceOver) nem teste com pessoas.

Uso: python scripts/revisar-acessibilidade.py http://localhost:4300 caminho/do/axe.min.js
"""
import json
import sys
from pathlib import Path

from playwright.sync_api import sync_playwright

BASE = next((a for a in sys.argv[1:] if a.startswith("http")), "http://localhost:4300").rstrip("/")
AXE = next((a for a in sys.argv[1:] if a.endswith(".js")), None)
PAGINAS = ["/", "/linha-do-tempo", "/periodo/internet", "/evento/unix", "/evento/pix",
           "/evento/turing-on-computable-numbers", "/personagens", "/tecnologias", "/exposicoes",
           "/busca?q=compilador", "/referencias", "/uso", "/sobre"]
CONTEXTOS = [("computador", 1366, 900, False), ("celular", 390, 844, True)]

ESTRUTURA = """() => {
  const titulos = [...document.querySelectorAll('h1,h2,h3,h4,h5,h6')]
    .filter(h => h.offsetParent !== null || getComputedStyle(h).position === 'fixed')
    .map(h => +h.tagName[1]);
  const saltos = [];
  for (let i = 1; i < titulos.length; i++) if (titulos[i] > titulos[i-1] + 1) saltos.push(`h${titulos[i-1]}->h${titulos[i]}`);
  const marcos = ['header','nav','main','footer'].filter(t => document.querySelector(t + ',[role=' + ({header:'banner',nav:'navigation',main:'main',footer:'contentinfo'})[t] + ']'));
  return { lang: document.documentElement.lang, h1: titulos.filter(n => n === 1).length, saltos, marcos,
           movimento: [...document.styleSheets].some(s => { try { return [...s.cssRules].some(r => r.media && r.media.mediaText.includes('prefers-reduced-motion')); } catch { return false; } }) };
}"""

FOCO = """() => {
  const el = document.activeElement;
  if (!el || el === document.body) return null;
  const r = el.getBoundingClientRect();
  const s = getComputedStyle(el);
  const visivel = r.width > 0 && r.height > 0 && s.visibility !== 'hidden' && s.opacity !== '0';
  const destaque = (s.outlineStyle !== 'none' && parseFloat(s.outlineWidth) > 0) || (s.boxShadow && s.boxShadow !== 'none');
  const nome = (el.getAttribute('aria-label') || el.innerText || el.getAttribute('title') || el.tagName).trim().slice(0, 40);
  return { id: el.outerHTML.slice(0, 120), nome, visivel, destaque, tag: el.tagName };
}"""

ALVOS = """() => {
  // Criterio 2.5.8 (WCAG 2.2, AA): alvo de pelo menos 24 x 24 px, com as excecoes do proprio criterio:
  // "inline" (link dentro de uma frase), "spacing" (circulo de 24 px centrado no alvo nao encosta em outro alvo)
  // e alvo ampliado pelo rotulo (checkbox dentro de <label>).
  const els = [...document.querySelectorAll('a[href],button,input,select,textarea,[role=button],[tabindex]:not([tabindex="-1"])')]
    .filter(el => { const s = getComputedStyle(el); const r = el.getBoundingClientRect(); return r.width > 0 && r.height > 0 && s.visibility !== 'hidden'; });
  const caixa = el => {
    const rotulo = el.tagName === 'INPUT' && el.closest('label');
    if (rotulo) return rotulo.getBoundingClientRect();
    // link "esticado": um ::after absoluto com inset 0 torna clicavel o cartao inteiro
    const depois = getComputedStyle(el, '::after');
    if (depois.content !== 'none' && depois.position === 'absolute') {
      let pai = el.parentElement;
      while (pai && getComputedStyle(pai).position === 'static') pai = pai.parentElement;
      if (pai) return pai.getBoundingClientRect();
    }
    return el.getBoundingClientRect();
  };
  const caixas = els.map(caixa);
  const emFrase = el => {
    if (getComputedStyle(el).display !== 'inline') return false;
    const pai = el.parentElement; if (!pai) return false;
    return (pai.innerText || '').trim().length > (el.innerText || '').trim().length + 3;
  };
  const dist = (cx, cy, r) => Math.hypot(Math.max(r.left - cx, 0, cx - r.right), Math.max(r.top - cy, 0, cy - r.bottom));
  const pequenos = [];
  els.forEach((el, i) => {
    const r = caixas[i];
    if (r.width >= 24 && r.height >= 24) return;
    if (emFrase(el)) return;
    const cx = (r.left + r.right) / 2, cy = (r.top + r.bottom) / 2;
    const encosta = caixas.some((o, j) => j !== i && !(o.left <= r.left && o.right >= r.right && o.top <= r.top && o.bottom >= r.bottom) && dist(cx, cy, o) < 12);
    if (encosta) pequenos.push({ w: Math.round(r.width), h: Math.round(r.height), nome: (el.getAttribute('aria-label') || el.innerText || el.tagName).trim().slice(0, 30) });
  });
  return pequenos;
}"""


def main():
    problemas, resumo, contraste = [], [], []
    with sync_playwright() as p:
        nav = p.chromium.launch()
        for nome, w, h, toque in CONTEXTOS:
            ctx = nav.new_context(viewport={"width": w, "height": h}, has_touch=toque, is_mobile=toque,
                                  color_scheme="dark", service_workers="block")
            pg = ctx.new_page()
            for caminho in PAGINAS:
                pg.goto(BASE + caminho, wait_until="networkidle")
                pg.wait_for_timeout(300)
                e = pg.evaluate(ESTRUTURA)
                if e["lang"] != "pt-BR":
                    problemas.append(f"{nome} {caminho}: lang='{e['lang']}'")
                if e["h1"] != 1:
                    problemas.append(f"{nome} {caminho}: {e['h1']} h1 visiveis")
                if e["saltos"]:
                    problemas.append(f"{nome} {caminho}: saltos de titulo {e['saltos']}")
                if set(e["marcos"]) != {"header", "nav", "main", "footer"}:
                    problemas.append(f"{nome} {caminho}: marcos encontrados {e['marcos']}")
                # link de pular: o primeiro Tab deve chegar nele, e Enter deve levar o foco ao conteudo
                pg.keyboard.press("Tab")
                primeiro = pg.evaluate(FOCO)
                pular = primeiro and "pular" in primeiro["nome"].lower()
                if not pular:
                    problemas.append(f"{nome} {caminho}: primeiro Tab nao chega ao link de pular ({primeiro and primeiro['nome']})")
                else:
                    pg.keyboard.press("Enter")
                    pg.wait_for_timeout(150)
                    dentro = pg.evaluate("() => !!document.activeElement.closest('main') || document.activeElement.tagName === 'MAIN'")
                    if not dentro:
                        problemas.append(f"{nome} {caminho}: o link de pular nao leva o foco ao conteudo principal")
                # percurso completo com Tab, a partir do topo
                pg.goto(BASE + caminho, wait_until="networkidle")
                vistos, invisiveis, sem_destaque, total = set(), [], [], 0
                for _ in range(250):
                    pg.keyboard.press("Tab")
                    f = pg.evaluate(FOCO)
                    if f is None:
                        break
                    if f["id"] in vistos:
                        break  # deu a volta: sem armadilha
                    vistos.add(f["id"])
                    total += 1
                    if not f["visivel"]:
                        invisiveis.append(f["nome"])
                    elif not f["destaque"]:
                        sem_destaque.append(f["nome"])
                else:
                    problemas.append(f"{nome} {caminho}: mais de 250 paradas de Tab sem voltar ao inicio (possivel armadilha)")
                if invisiveis:
                    problemas.append(f"{nome} {caminho}: foco em elemento invisivel {invisiveis[:3]}")
                if sem_destaque:
                    problemas.append(f"{nome} {caminho}: foco sem destaque {sem_destaque[:3]}")
                linha = {"contexto": nome, "pagina": caminho, "paradas_tab": total, **{k: e[k] for k in ("h1", "marcos")}}
                if toque:
                    pequenos = pg.evaluate(ALVOS)
                    linha["alvos_menores_que_24px"] = len(pequenos)
                    if pequenos:
                        problemas.append(f"{nome} {caminho}: alvos de toque < 24px {pequenos[:3]}")
                if AXE and Path(AXE).exists():
                    # sem transicoes: medir no meio de uma troca de tema daria cores intermediarias
                    pg.add_style_tag(content="*,*::before,*::after{transition:none!important;animation:none!important}")
                    for tema in ("escuro", "claro"):
                        pg.emulate_media(color_scheme="dark" if tema == "escuro" else "light")
                        pg.evaluate("t => { try { localStorage.setItem('museu.tema', t); } catch {} document.documentElement.dataset.tema = t; }", tema)
                        pg.wait_for_timeout(400)
                        pg.add_script_tag(path=AXE)
                        # os pseudo-elementos dos cartoes sao decorativos (brilho com opacidade 0 e filete);
                        # o axe nao decide o contraste sobre eles, entao a medicao e repetida sem eles
                        pg.add_style_tag(content=".cartao::before,.cartao::after,.destaque::before,.destaque::after{display:none!important}")
                        r = pg.evaluate("async () => { const x = await axe.run(document, {runOnly: ['color-contrast']}); return x.violations.concat(x.incomplete); }")
                        for item in r:
                            for n in item["nodes"]:
                                contraste.append(f"{nome}/{tema} {caminho}: {n['target'][0]} ({n.get('any', [{}])[0].get('message', '')[:90]})")
                        pg.emulate_media(color_scheme="dark")
                resumo.append(linha)
                if caminho == "/" and nome == "computador":
                    resumo.append({"prefers_reduced_motion_no_css": e["movimento"]})
            ctx.close()
        nav.close()
    Path("revisao-acessibilidade.json").write_text(json.dumps({"resumo": resumo, "problemas": problemas,
                                                               "contraste_para_revisar": contraste}, ensure_ascii=False, indent=2))
    print(f"Telas x contextos revisados: {len([r for r in resumo if 'pagina' in r])}")
    print(f"Paradas de Tab por tela (min-max): {min(r['paradas_tab'] for r in resumo if 'pagina' in r)}-{max(r['paradas_tab'] for r in resumo if 'pagina' in r)}")
    print(f"Problemas: {len(problemas)}")
    for linha in problemas[:40]:
        print(" -", linha)
    print(f"Contraste que o axe nao conseguiu decidir (revisar a olho): {len(contraste)}")
    for linha in sorted(set(contraste))[:15]:
        print(" -", linha)


if __name__ == "__main__":
    main()
