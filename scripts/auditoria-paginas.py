"""Auditoria de todas as paginas do museu com Playwright, contra a API real e o Angular.

Uso (com a API em :8080 e o Angular em :4200 rodando):
    pip install playwright
    python -m playwright install chromium
    python scripts/auditoria-paginas.py http://localhost:4200

Percorre as paginas gerais e todos os verbetes em quatro contextos (desktop e celular, modos claro e
escuro) e confere: titulo e data iguais aos da API, nota da data, imagem ou recurso visual presente,
imagens carregadas (naturalWidth > 0), texto alternativo e legenda, sumario apontando para secoes
existentes, anterior/proximo na ordem cronologica, links internos validos, ausencia de rolagem
horizontal, diagramas que respondem ao clique, fontes visiveis, ordem dos cartoes igual a da API
(linha do tempo, periodos, exposicoes) e erros de JavaScript. Grava o resumo em auditoria-paginas.json.
A opcao --stub-imagens troca as imagens externas por uma imagem local (so para ambientes sem internet).
"""
import json, re, sys, urllib.request
sys.stdout.reconfigure(encoding="utf-8")
from playwright.sync_api import sync_playwright
B = sys.argv[1].rstrip('/') if len(sys.argv) > 1 and sys.argv[1].startswith('http') else 'http://127.0.0.1:8099'
API = B + '/api'
STUB = '--stub-imagens' in sys.argv
get = lambda p: json.load(urllib.request.urlopen(API + p))
eventos = get('/eventos'); slugs = [e['slug'] for e in eventos]
VIS = 'app-figura, app-diagrama, app-cpf-digitos, app-recursao, app-atencao, app-maquina-turing, app-programa-armazenado, app-camadas-gnu-linux, app-jvm, app-fluxo-pix, app-fluxo-llm, .comparar'
falhas = []; por_verbete = {}
def data_txt(e): return ('cerca de ' if e.get('dataAproximada') else '') + e['dataExibicao']
with sync_playwright() as p:
    br = p.chromium.launch()
    contextos = [('desk-claro', dict(width=1366, height=900), 'claro'), ('desk-escuro', dict(width=1366, height=900), 'escuro'),
                 ('mob-claro', dict(width=390, height=844), 'claro'), ('mob-escuro', dict(width=390, height=844), 'escuro')]
    for nome, vp, tema in contextos:
        mob = nome.startswith('mob')
        ctx = br.new_context(viewport=vp, has_touch=mob, is_mobile=mob)
        ctx.add_init_script(f"localStorage.setItem('museu.tema','{tema}')")
        pg = ctx.new_page(); erros = []
        pg.on('pageerror', lambda e: erros.append(str(e)))
        if STUB:
            img = open(sys.argv[sys.argv.index('--stub-imagens') + 1], 'rb').read() if len(sys.argv) > sys.argv.index('--stub-imagens') + 1 else b''
            pg.route(re.compile(r'https://(commons\.wikimedia\.org|upload\.wikimedia\.org|thumb\.wikimedia\.org|www\.gov\.br|www\.tse\.jus\.br|tdn\.totvs\.com|raw\.githubusercontent\.com|live\.staticflickr\.com)/.*'),
                     lambda r: r.fulfill(status=200, body=img, content_type='image/jpeg'))
        # paginas gerais
        for rota, sel in [('/', 'h1'), ('/linha-do-tempo', 'app-evento-card'), ('/exposicoes', '.cartao'), ('/personagens', 'h1'),
                          ('/tecnologias', 'h1'), ('/fontes', 'h1'), ('/sobre', 'h1'), ('/busca?q=advpl', 'app-evento-card'),
                          ('/busca?q=linux&ordem=cronologica', 'app-evento-card')]:
            pg.goto(B + rota)
            try: pg.wait_for_selector(sel, timeout=8000)
            except Exception: falhas.append(f'{nome} {rota}: não renderizou ({sel})'); continue
            larg = pg.evaluate("document.documentElement.scrollWidth - innerWidth")
            if larg > 1: falhas.append(f'{nome} {rota}: rolagem horizontal {larg}px')
        # linha do tempo: ordem dos cartoes = ordem da API
        pg.goto(B + '/linha-do-tempo'); pg.wait_for_selector('app-evento-card')
        dom = pg.eval_on_selector_all('app-evento-card h3 a', 'els=>els.map(e=>e.getAttribute("href").split("/").pop())')
        if dom != slugs: falhas.append(f'{nome} linha do tempo: ordem dos cartões difere da API')
        # periodos
        for per in get('/periodos'):
            pg.goto(B + '/periodo/' + per['slug']); pg.wait_for_selector('app-evento-card')
            dom = pg.eval_on_selector_all('app-evento-card h3 a', 'els=>els.map(e=>e.getAttribute("href").split("/").pop())')
            api = [e['slug'] for e in get(f"/periodos/{per['slug']}/eventos")]
            if dom != api: falhas.append(f"{nome} período {per['slug']}: ordem difere")
        # exposicoes
        expos = get('/exposicoes')
        pg.goto(B + '/exposicoes'); pg.wait_for_selector('.cartao')
        dom = pg.eval_on_selector_all('.cartao h3 a', 'els=>els.map(e=>e.getAttribute("href").split("/").pop())')
        if dom != [x['slug'] for x in expos]: falhas.append(f'{nome} exposições: ordem difere')
        for x in expos:
            pg.goto(B + '/exposicao/' + x['slug']); pg.wait_for_selector('app-evento-card')
        # verbetes
        for i, s in enumerate(slugs):
            e = get('/eventos/' + s)
            pg.goto(B + '/evento/' + s)
            try: pg.wait_for_selector('app-texto-rico h2', timeout=8000)
            except Exception: falhas.append(f'{nome} {s}: texto não renderizou'); continue
            r = por_verbete.setdefault(s, {})
            h1 = pg.locator('h1').first.inner_text().strip()
            if h1 != e['titulo']: falhas.append(f'{nome} {s}: título "{h1}" difere')
            faixa = pg.locator('.verbete-cabeca .faixa').text_content().strip()
            if faixa != data_txt(e): falhas.append(f'{nome} {s}: data "{faixa}" difere de "{data_txt(e)}"')
            if e.get('notaData') and pg.locator('.nota-data').count() == 0: falhas.append(f'{nome} {s}: nota da data ausente')
            nvis = pg.locator(VIS).count(); r['visuais'] = nvis
            if nvis < 1: falhas.append(f'{nome} {s}: sem imagem nem recurso visual')
            # imagens: alt e credito
            figs = pg.locator('app-figura figure')
            for k in range(figs.count()):
                f = figs.nth(k)
                if not (f.locator('img').get_attribute('alt') or '').strip(): falhas.append(f'{nome} {s}: imagem sem alt')
                if not f.locator('figcaption').count(): falhas.append(f'{nome} {s}: imagem sem legenda/crédito')
            r['imagens_no_texto'] = figs.count()
            if not STUB and figs.count():
                pg.evaluate("Promise.all([...document.querySelectorAll('app-figura img')].map(i => (i.scrollIntoView(), i.complete ? 0 : new Promise(r => { i.onload = i.onerror = r; setTimeout(r, 8000); }))))")
                quebradas = pg.eval_on_selector_all('app-figura img', 'els=>els.filter(i=>!i.naturalWidth).map(i=>i.getAttribute("src"))')
                for q in quebradas: falhas.append(f'{nome} {s}: imagem não carregou {q}')
            # sumario aponta para secoes existentes
            for alvo in pg.eval_on_selector_all('.sumario a', 'els=>els.map(e=>e.getAttribute("href"))'):
                if pg.locator(alvo).count() == 0: falhas.append(f'{nome} {s}: sumário aponta para {alvo} inexistente')
            # anterior/proximo
            prev = pg.locator('a[rel=prev]'); nxt = pg.locator('a[rel=next]')
            esp_prev = slugs[i - 1] if i > 0 else None; esp_next = slugs[i + 1] if i < len(slugs) - 1 else None
            got_prev = prev.get_attribute('href').split('/')[-1] if prev.count() else None
            got_next = nxt.get_attribute('href').split('/')[-1] if nxt.count() else None
            if (got_prev, got_next) != (esp_prev, esp_next): falhas.append(f'{nome} {s}: anterior/próximo {got_prev}/{got_next} ≠ {esp_prev}/{esp_next}')
            # links internos
            for h in pg.eval_on_selector_all('app-texto-rico a[href^="/evento/"]', 'els=>els.map(e=>e.getAttribute("href"))'):
                if h.split('/')[-1] not in slugs: falhas.append(f'{nome} {s}: link interno quebrado {h}')
            larg = pg.evaluate("Math.max(document.documentElement.scrollWidth, Math.ceil(document.querySelector('.verbete-texto').getBoundingClientRect().right)) - innerWidth")
            if larg > 1: falhas.append(f'{nome} {s}: rolagem horizontal {larg}px')
            d = pg.locator('app-diagrama')
            if d.count():
                pecas = d.first.locator('.peca'); ult = pecas.nth(pecas.count() - 1)
                ult.scroll_into_view_if_needed(); (ult.tap() if mob else ult.click()); pg.wait_for_timeout(200)
                if ult.locator('.nome').inner_text() not in d.first.locator('.descricao').inner_text():
                    falhas.append(f'{nome} {s}: diagrama não respondeu')
            if pg.locator('app-fontes-lista li').count() < 1: falhas.append(f'{nome} {s}: sem fontes visíveis')
            r['fontes'] = pg.locator('app-fontes-lista li').count()
            r['relacionados'] = len(e['relacionados'])
        if erros: falhas.append(f'{nome}: erros JS {erros[:3]}')
        ctx.close()
    br.close()
por_verbete['_imagens'] = 'simuladas' if STUB else 'reais'  # registra se as imagens externas foram carregadas de verdade
json.dump(por_verbete, open('auditoria-paginas.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print(f'{len(slugs)} verbetes x {len(contextos)} contextos (desktop/celular, claro/escuro) + páginas gerais')
print(f'{len(falhas)} falhas'); [print(' -', f) for f in falhas[:60]]
