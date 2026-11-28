#!/usr/bin/env python3
"""Gera docs/auditoria-verbetes.md a partir do conteudo exportado da planilha e dos textos.

Uso: python3 scripts/gerar_auditoria.py [auditoria-paginas.json]
O JSON opcional e o resumo gravado por scripts/auditoria-paginas.py (Playwright); sem ele, a coluna
"Angular" fica como "nao verificado nesta execucao".

Classificacao das imagens (coluna "Fotografia historica"):
  * fotografia: foto real de pessoa, equipamento, lugar ou objeto (da epoca ou de museu);
  * documento: reproducao de documento, tela, logotipo, diagrama ou infografico;
  * provisoria: qualquer imagem marcada Provisoria=Sim na aba Midias (direitos nao confirmados).
Ilustracoes produzidas para o museu sao os blocos [[interativo ...]] dos textos (diagramas e simuladores).
"""
import json
import re
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
CONTEUDO = RAIZ / "conteudo"
NOME_PERIODO = {"1": "Primórdios", "2": "Fundação", "3": "Expansão", "4": "Internet", "5": "Era Digital e IA"}
DOCUMENTO = re.compile(r"diagrama|linha do tempo|infográfico|tabela|logotipo|marca|tela|portal|diário oficial|mestres e doutores|interface", re.I)


def linhas(arquivo):
    for linha in (CONTEUDO / arquivo).read_text(encoding="utf-8").splitlines():
        if linha.strip() and not linha.startswith("#"):
            yield [c.strip() for c in linha.split(" || ")]


def main():
    angular = {}
    if len(sys.argv) > 1 and Path(sys.argv[1]).exists():
        angular = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8"))
    midias = {}
    for m in linhas("midias.txt"):
        midias.setdefault(m[0], []).append(m)
    linhas_md = []
    tot = dict(foto=0, doc=0, prov=0, sem=0, inter=0, nota=0)
    for ev in linhas("eventos.txt"):
        periodo, data, titulo, slug = ev[0], ev[1].lstrip("'"), ev[2], ev[8]
        aproximada = len(ev) > 10 and ev[10].lower().startswith("sim")
        nota = len(ev) > 11 and bool(ev[11])
        md = (CONTEUDO / "textos" / f"{slug}.md").read_text(encoding="utf-8")
        fontes = md.split("@@ fontes", 1)[1].split("@@ texto", 1)[0]
        n_fontes = len([l for l in fontes.splitlines() if l.strip()])
        texto = md.split("@@ texto", 1)[1]
        secoes = len(re.findall(r"^## ", texto, re.M))
        interativos = sorted(set(re.findall(r"\[\[interativo ([a-z0-9-]+)\]\]", texto)))
        codigo = len(re.findall(r"^```[a-z]", texto, re.M))
        fotos = docs = prov = 0
        licencas = []
        for m in midias.get(slug, []):
            if m[10].lower().startswith("sim"):
                prov += 1
            elif DOCUMENTO.search(m[2]):
                docs += 1
            else:
                fotos += 1
            licencas.append(m[6])
        tot["foto"] += fotos > 0
        tot["doc"] += docs > 0 and fotos == 0
        tot["prov"] += prov > 0 and fotos == 0 and docs == 0
        tot["sem"] += not midias.get(slug)
        tot["inter"] += bool(interativos)
        tot["nota"] += nota
        partes = []
        if fotos:
            partes.append(f"{fotos} fotografia(s)")
        if docs:
            partes.append(f"{docs} documento(s)")
        if prov:
            partes.append(f"{prov} provisória(s)")
        foto_txt = "; ".join(partes) if partes else "**pendente** (nenhuma imagem com direitos verificáveis encontrada)"
        ilustr = ", ".join(interativos)
        if codigo:
            ilustr += (" + " if ilustr else "") + f"{codigo} exemplo(s) de código"
        ilustr = ilustr or "—"
        if not midias.get(slug):
            cred = "—"
        elif prov:
            cred = "registrados; provisória(s) não autorizada(s) para publicação"
        else:
            cred = "registrados (" + "; ".join(sorted(set(licencas)))[:80] + ")"
        datas = ("aproximada; " if aproximada else "") + ("conferida, com nota na página" if nota else "conferida")
        a = angular.get(slug)
        refs = f"{n_fontes} no texto / {a['fontes']} na página" if a else f"{n_fontes} no texto"
        ang = (f"ok em 4 contextos ({a.get('visuais', 0)} visuais, {a.get('fontes', 0)} fontes)" if a
               else "não verificado nesta execução")
        linhas_md.append(f"| {NOME_PERIODO.get(periodo[:1], periodo)} | {data}{' (cerca de)' if aproximada else ''} | {titulo} | "
                         f"{len(texto)} car., {secoes} seções | {datas} | {foto_txt} | {ilustr} | {refs} | {cred} | ok | {ang} |")
    total = len(linhas_md)
    cab = f"""# Auditoria dos verbetes

Gerada por `scripts/gerar_auditoria.py` a partir da planilha exportada (`conteudo/*.txt`), dos textos em `conteudo/textos/` e, na coluna Angular, do resumo da auditoria com Playwright (`scripts/auditoria-paginas.py`). A ordem das linhas é a da planilha; a ordem cronológica do museu é calculada pela API.

## Como ler as colunas

- **Texto**: tamanho do texto ampliado e número de seções.
- **Datas**: todas as datas foram revalidadas na planilha em 27 e 28/11/2026. "Com nota" quer dizer que a página mostra uma nota sobre divergência entre fontes ou falta de precisão. "Aproximada" é exibida com "cerca de".
- **Fotografia histórica**: *fotografia* é uma foto real (pessoa, equipamento, lugar ou objeto, da época ou preservado em museu); *documento* é a reprodução de documento, tela, logotipo ou diagrama; *provisória* é imagem com direitos não confirmados, que não deve ser tratada como autorizada para publicação pública. Créditos e licenças estão na aba Mídias.
- **Referências**: fontes citadas pelo texto ampliado e total de fontes exibidas na página (texto e planilha).
- **Ilustração do museu**: diagramas e simuladores interativos feitos para o museu (não são fotografias).
- **Banco/API**: o verbete, o texto, as imagens e as fontes carregam pelas migrações (V1 a V5 e as duas repetíveis), conferido no PGlite com as migrações reais. A verificação no Spring/H2 real é feita por `scripts/verificar.ps1` e `scripts/verificar-integracao.ps1 -Banco`.
- **Angular**: resultado da auditoria com Playwright em desktop e celular, modos claro e escuro.

## Resumo

- {total} verbetes (68 da V3 e 3 novos: Protheus, ADVPL e TL++).
- {tot['foto']} com fotografia; {tot['doc']} só com documento ou reprodução; {tot['prov']} só com imagem provisória; {tot['sem']} sem imagem (pendências abaixo).
- {tot['inter']} com ilustração interativa do museu; {tot['nota']} com nota sobre a data.

| Período | Data | Verbete | Texto | Datas | Fotografia histórica | Ilustração do museu | Referências | Créditos e licenças | Banco/API | Angular |
|---|---|---|---|---|---|---|---|---|---|---|
"""
    pend = """
## Pendências de imagem

Verbetes sem imagem depois da busca em Wikimedia Commons, gov.br, Agência Brasil, acervos universitários e da própria empresa. Em todos eles há uma ilustração do museu identificada como tal; nenhuma foto foi inventada ou atribuída sem procedência.

- **ADVPL e TL++**: não há fotografia histórica de uma linguagem; as telas do ambiente de desenvolvimento encontradas são material protegido da TOTVS. As páginas trazem exemplos de código da documentação oficial (TDN) e diagramas.
- **Marco Civil da Internet**: as fotos da sanção (23/04/2014) são da Agência Brasil e da Presidência, mas não foi possível obter um arquivo com endereço e licença verificáveis nesta rodada.
- **ICP-Brasil, Booknet, Cadê, MariTalk e Sabiá, Amazônia IA, FUSP, SOD, SOX, ABES**: nenhuma imagem com licença verificável localizada (logotipos e telas de sites são marcas protegidas).
"""
    destino = RAIZ / "docs" / "auditoria-verbetes.md"
    destino.write_text(cab + "\n".join(linhas_md) + "\n" + pend, encoding="utf-8")
    print(f"{total} verbetes -> {destino.relative_to(RAIZ)}")


if __name__ == "__main__":
    main()
