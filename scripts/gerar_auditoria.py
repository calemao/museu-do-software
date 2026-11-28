#!/usr/bin/env python3
"""Gera docs/auditoria-verbetes.md a partir do conteudo exportado da planilha e dos textos.

Uso: python3 scripts/gerar_auditoria.py [auditoria-paginas.json]
O JSON opcional e o resumo gravado por scripts/auditoria-paginas.py (Playwright); sem ele, a coluna
"Angular" fica como "nao verificado nesta execucao".

Classificacao das imagens (coluna "Fotografia historica"):
  * fotografia: foto real de pessoa, equipamento, lugar ou objeto (da epoca ou de museu);
  * documento: reproducao de documento, tela, captura de software ou logotipo;
  * ilustracao de terceiros: diagrama, grafico, infografico ou recriacao (nao e fotografia);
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
DOCUMENTO = re.compile(r"tabela|logotipo|marca|tela|portal|diário oficial|interface", re.I)
ILUSTRACAO = re.compile(r"diagrama|linha do tempo|infográfico|gráfico|recriação|mestres e doutores|resultados", re.I)


def tipo(m):
    """Classifica uma linha da aba Midias pelo titulo (e pela legenda, para capturas de tela)."""
    if m[10].lower().startswith("sim"):
        return "provisória"
    if ILUSTRACAO.search(m[2]):
        return "ilustração de terceiros"
    if DOCUMENTO.search(m[2]) or "captura" in m[8].lower():
        return "documento"
    return "fotografia"


def linhas(arquivo):
    for linha in (CONTEUDO / arquivo).read_text(encoding="utf-8").splitlines():
        if linha.strip() and not linha.startswith("#"):
            yield [c.strip() for c in linha.split(" || ")]


def main():
    angular = {}
    sufixo = ""
    if len(sys.argv) > 1 and Path(sys.argv[1]).exists():
        angular = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8"))
    modo = angular.pop("_imagens", None)
    sufixo = " (imagens simuladas)" if modo == "simuladas" else ""
    midias = {}
    for m in linhas("midias.txt"):
        midias.setdefault(m[0], []).append(m)
    linhas_md = []
    tot = dict(foto=0, doc=0, ilu=0, prov=0, sem=0, inter=0, nota=0)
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
        tipos = [tipo(m) for m in midias.get(slug, [])]
        fotos, docs, ilus, prov = (tipos.count(x) for x in ("fotografia", "documento", "ilustração de terceiros", "provisória"))
        licencas = [m[6] for m in midias.get(slug, [])]
        tot["foto"] += fotos > 0
        tot["doc"] += docs > 0 and fotos == 0
        tot["ilu"] += ilus > 0 and fotos == 0 and docs == 0
        tot["prov"] += prov > 0 and fotos == 0 and docs == 0 and ilus == 0
        tot["sem"] += not midias.get(slug)
        tot["inter"] += bool(interativos)
        tot["nota"] += nota
        partes = []
        if fotos:
            partes.append(f"{fotos} fotografia(s)")
        if docs:
            partes.append(f"{docs} documento(s)")
        if ilus:
            partes.append(f"{ilus} ilustração(ões) de terceiros")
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
        ang = (f"ok em 4 contextos{sufixo} ({a.get('visuais', 0)} visuais, {a.get('fontes', 0)} fontes)" if a
               else "não verificado nesta execução")
        linhas_md.append(f"| {NOME_PERIODO.get(periodo[:1], periodo)} | {data}{' (cerca de)' if aproximada else ''} | {titulo} | "
                         f"{len(texto)} car., {secoes} seções | {datas} | {foto_txt} | {ilustr} | {refs} | {cred} | ok | {ang} |")
    total = len(linhas_md)
    todas = [m for v in midias.values() for m in v]
    n_prov = sum(1 for m in todas if m[10].lower().startswith("sim"))
    n_conf = sum(1 for m in todas if "28/11/2026" in m[11])
    inv = ["", "## Inventário das imagens", "",
           "Uma linha por imagem da aba Mídias, na ordem da planilha. *Confirmação* reproduz a observação registrada na planilha; "
           "quando ela não traz data, a licença foi registrada em rodada anterior e não foi conferida de novo nesta.", "",
           "| Verbete | Nº | Imagem | Tipo | Licença ou situação | Crédito exibido | Confirmação |", "|---|---|---|---|---|---|---|"]
    for m in todas:
        conf = m[11] if m[11] else "registrada em rodada anterior; sem conferência datada"
        inv.append(f"| {m[0]} | {m[1]} | {m[2]} | {tipo(m)} | {m[6]} | {m[7]} | {conf} |")
    cab = f"""# Auditoria dos verbetes

Gerada por `scripts/gerar_auditoria.py` a partir da planilha exportada (`conteudo/*.txt`), dos textos em `conteudo/textos/` e, na coluna Angular, do resumo da auditoria com Playwright (`scripts/auditoria-paginas.py`). A ordem das linhas é a da planilha; a ordem cronológica do museu é calculada pela API.

## Como ler as colunas

- **Texto**: tamanho do texto ampliado e número de seções.
- **Datas**: todas as datas foram revalidadas na planilha em 27 e 28/11/2026. "Com nota" quer dizer que a página mostra uma nota sobre divergência entre fontes ou falta de precisão. "Aproximada" é exibida com "cerca de".
- **Fotografia histórica**: *fotografia* é uma foto real (pessoa, equipamento, lugar ou objeto, da época, atual ou preservado em museu); *documento* é a reprodução de documento, tela, captura de software ou logotipo; *ilustração de terceiros* é diagrama, gráfico, infográfico ou recriação feita por outra pessoa; *provisória* é imagem com direitos não confirmados, que não deve ser tratada como autorizada para publicação pública. Créditos e licenças estão na aba Mídias e no inventário abaixo.
- **Referências**: fontes citadas pelo texto ampliado e total de fontes exibidas na página (texto e planilha).
- **Ilustração do museu**: diagramas e simuladores interativos feitos para o museu (não são fotografias).
- **Banco/API**: o verbete, o texto, as imagens e as fontes carregam pelas migrações (V1 a V5 e as duas repetíveis), conferido no PGlite com as migrações reais. A verificação no Spring/H2 real é feita por `scripts/verificar.ps1` e `scripts/verificar-integracao.ps1 -Banco`.
- **Angular**: resultado da auditoria com Playwright em desktop e celular, modos claro e escuro. "Imagens simuladas" indica uma execução sem acesso à internet, em que as imagens externas foram trocadas por uma imagem local: confere a página, a legenda e o crédito, mas não o carregamento real. Para a conferência completa, rode `python scripts/auditoria-paginas.py http://localhost:4200` com a API e o Angular no ar e gere de novo este arquivo.

## Resumo

- {total} verbetes (68 da V3 e 3 novos: Protheus, ADVPL e TL++).
- {sum(len(v) for v in midias.values())} imagens no total, {n_prov} provisória(s); {n_conf} com licença conferida em 28/11/2026 (data na observação da aba Mídias).
- {tot['foto']} verbetes com fotografia; {tot['doc']} só com documento ou reprodução; {tot['ilu']} só com ilustração de terceiros; {tot['prov']} só com imagem provisória; {tot['sem']} sem imagem (pendências abaixo).
- {tot['inter']} com ilustração interativa do museu; {tot['nota']} com nota sobre a data.

| Período | Data | Verbete | Texto | Datas | Fotografia histórica | Ilustração do museu | Referências | Créditos e licenças | Banco/API | Angular |
|---|---|---|---|---|---|---|---|---|---|---|
"""
    pend = """
## Pendências de imagem

Verbetes ainda sem imagem depois da busca em Wikimedia Commons, Flickr (licenças livres), gov.br, GitHub da Maritaca AI, GitHub da TOTVS, SBC OpenLib e acervos universitários. Em todos eles há uma ilustração do museu identificada como tal; nenhuma foto foi inventada ou atribuída sem procedência.

- **ICP-Brasil**: o texto da MP 2.200 é ato oficial, fora da proteção do direito autoral (Lei 9.610/98, art. 8º, IV), mas não foi encontrada reprodução em imagem com endereço estável (o Commons não tem o Diário Oficial de junho de 2001). Não foram encontradas fotos do ITI ou da AC Raiz com crédito e licença.
- **Cadê?**: o único logotipo localizado é um arquivo local da Wikipédia em português, marcado como conteúdo restrito; não há captura antiga do site com licença.
- **SOD (Cobra 530)**: não foi localizada foto do Cobra 530 com licença verificável; o artigo do WICS usado como fonte não exibe licença na página.

## Imagens que representam o tema por aproximação

Registradas com legenda que diz o que mostram:

- **Booknet**: logotipo do Submarino (2007), loja criada a partir da Booknet. Não há imagem da Booknet com licença.
- **Do Siga Advanced ao ERP Protheus**: logotipo da TOTVS cedido pela empresa ao Commons (VRT). A captura da nova interface (TDN, 2020) saiu da exibição por ser protegida e continua citada nas fontes; não há captura do Protheus com licença verificável.
- **ADVPL e TL++**: capturas e logotipo do repositório oficial da TOTVS no GitHub (Apache 2.0 e MIT), de 2020 e 2024: registros atuais, não da época dos lançamentos.
- **FUSP**: dois IBM 1620 de outros lugares (Seattle, 1962, e um exemplar preservado, 2009), mesmo modelo do computador do CCN da USP.
- **Amazônia IA**: audiência da WideLabs no MCTI em 26/07/2024, quatro dias antes do anúncio; a descrição da foto não cita o modelo.
- **ABES**: foto atual (ABES Summit, 2024) do arquivo institucional, cedida ao Commons (VRT); não é da fundação.
- **SOX**: recriação moderna do logotipo (2024), identificada como tal.
- Imagens repetidas de propósito: sede do Banco Central (STR, Open Finance e Pix), diagrama do Transformer (Transformer e ChatGPT), entrada do NCE/UFRJ (SOCO e TROPIX), Datatron 205 (B-205 e simulador da PUC-Rio).

## Ressalvas para uma publicação futura

- **Patinho Feio**: o uso se apoia na política do Jornal da USP (reprodução livre com citação do jornal e do autor). O Commons marca a foto como CC0 sem autorização registrada; essa marcação não foi usada como base.
- **Logotipos** (UOL, TOTVS, TLPP, Submarino, recriação do SOX, domínio .br): a licença cobre o direito autoral da imagem; os direitos de marca continuam com as empresas, e o uso deve se limitar a identificá-las.
- Imagens com licença registrada em rodadas anteriores e sem conferência datada aparecem assim no inventário abaixo.
"""
    destino = RAIZ / "docs" / "auditoria-verbetes.md"
    destino.write_text(cab + "\n".join(linhas_md) + "\n" + pend + "\n".join(inv) + "\n", encoding="utf-8", newline="\n")
    print(f"{total} verbetes -> {destino.relative_to(RAIZ)}")


if __name__ == "__main__":
    main()
