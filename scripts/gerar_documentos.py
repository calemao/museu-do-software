#!/usr/bin/env python3
"""
Gera os documentos de entrega (DOCX editável + PDF) a partir dos arquivos Markdown de entregas/.

Apresentação conforme a ABNT NBR 14724:2024 (trabalhos acadêmicos) e a NBR 10719 (relatório técnico),
com sumário pela NBR 6027:2012, numeração progressiva pela NBR 6024:2012 e resumo pela NBR 6028:2021:

- papel A4; margens de 3 cm (superior e esquerda) e 2 cm (inferior e direita);
- Arial 12 no texto; 10 em citações longas, legendas, fontes, tabelas, quadros e número de página;
- espaçamento 1,5 no texto e simples em citações longas, legendas, fontes, referências, resumo e natureza;
- recuo de 1,5 cm na primeira linha dos parágrafos; citação longa com recuo de 4 cm;
- seções primárias em página nova, em caixa alta e negrito; secundárias em caixa alta; terciárias em negrito;
- títulos sem indicativo numérico (resumo, listas, sumário, referências) centralizados;
- páginas pré-textuais contadas e não numeradas (a capa não é contada); número em algarismos arábicos no
  canto superior direito a partir da primeira página textual;
- ilustrações, quadros e tabelas com designação, número e título acima e fonte abaixo (filtro abnt.lua);
  tabelas no padrão do IBGE, sem traços verticais nas bordas; quadros com bordas.

Requisitos: pandoc, LibreOffice (soffice, com o módulo uno do Python) e python-docx.
Uso (na raiz do repositório):  python scripts/gerar_documentos.py  [arquivo.md ...]
"""
import copy
import shutil
import subprocess
import sys
import time
from pathlib import Path

from docx import Document
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Cm, Pt
from docx.table import Table

RAIZ = Path(__file__).resolve().parent.parent
AQUI = RAIZ / "entregas"
FILTRO = Path(__file__).resolve().parent / "abnt.lua"
DOCUMENTOS = [
    AQUI / "construcao-software" / "construcao-de-software-ii.md",
    AQUI / "teste-de-software" / "testes-de-unidade.md",
    AQUI / "ihc" / "projeto-de-interacao.md",
    AQUI / "analise-algoritmos" / "relatorio-tecnico.md",
    AQUI / "paradigmas-programacao" / "paradigmas-de-programacao.md",
    AQUI / "empreendedorismo" / "empreendedorismo.md",
    AQUI / "empreendedorismo" / "manual-da-marca.md",
]
MARCA_FIM_PRE = "§FIM-PRETEXTUAL§"
FONTE = "Arial"


def estilo(doc, nome, tamanho=12, negrito=False, alinhamento=None, recuo=None, espaco=1.5,
           antes=0, depois=0, recuo_esq=None, fonte=FONTE, junto=False, caixa_alta=False, italico=False):
    try:
        s = doc.styles[nome]
    except KeyError:
        s = doc.styles.add_style(nome, 1)
    s.font.name = fonte
    s.font.size = Pt(tamanho)
    s.font.bold = negrito
    s.font.italic = italico
    s.font.all_caps = caixa_alta
    s.font.color.rgb = None
    pf = s.paragraph_format
    if alinhamento is not None:
        pf.alignment = alinhamento
    pf.first_line_indent = recuo
    pf.left_indent = recuo_esq
    pf.line_spacing = espaco
    pf.space_before = Pt(antes)
    pf.space_after = Pt(depois)
    pf.keep_with_next = junto
    return s


def nivel_estrutura(s, nivel):
    ppr = s.element.get_or_add_pPr()
    for velho in ppr.findall(qn("w:outlineLvl")):
        ppr.remove(velho)
    if nivel is not None:
        el = OxmlElement("w:outlineLvl")
        el.set(qn("w:val"), str(nivel))
        ppr.append(el)  # sem isto o LibreOffice não põe o título no sumário


def criar_referencia(destino: Path):
    """Cria o reference.docx que o pandoc usa como modelo de estilos."""
    destino.write_bytes(subprocess.run(["pandoc", "--print-default-data-file", "reference.docx"],
                                       check=True, capture_output=True).stdout)
    doc = Document(destino)
    j, c, e = WD_ALIGN_PARAGRAPH.JUSTIFY, WD_ALIGN_PARAGRAPH.CENTER, WD_ALIGN_PARAGRAPH.LEFT
    estilo(doc, "Normal", alinhamento=j)
    estilo(doc, "Body Text", alinhamento=j, recuo=Cm(1.5))
    estilo(doc, "First Paragraph", alinhamento=j, recuo=Cm(1.5))
    estilo(doc, "Compact", alinhamento=j)
    # seções: primária em caixa alta e negrito, em página nova; secundária em caixa alta;
    # terciária em negrito; quaternária normal; quinária em itálico (NBR 6024:2012)
    formatos = [(True, True, False), (False, True, False), (True, False, False), (False, False, False),
                (False, False, True)]
    for i, (neg, alta, ita) in enumerate(formatos, start=1):
        h = estilo(doc, f"Heading {i}", negrito=neg, caixa_alta=alta, italico=ita, alinhamento=e,
                   antes=0 if i == 1 else 18, depois=18, junto=True)
        h.paragraph_format.page_break_before = i == 1
        nivel_estrutura(h, i - 1)
    nivel_estrutura(estilo(doc, "Titulo Sem Numero", negrito=True, caixa_alta=True, alinhamento=c, depois=18,
                           junto=True), None)
    estilo(doc, "Capa", alinhamento=c)
    estilo(doc, "Natureza", alinhamento=j, espaco=1.0, recuo_esq=Cm(8))
    estilo(doc, "Resumo", alinhamento=j, espaco=1.0, depois=12)
    estilo(doc, "Citacao", tamanho=10, alinhamento=j, espaco=1.0, recuo_esq=Cm(4), antes=6, depois=12)
    estilo(doc, "Block Text", tamanho=10, alinhamento=j, espaco=1.0, recuo_esq=Cm(4), antes=6, depois=12)
    for tipo in ("Figura", "Quadro", "Tabela"):
        estilo(doc, f"Legenda {tipo}", tamanho=10, alinhamento=c, espaco=1.0, antes=12, depois=6, junto=True)
    estilo(doc, "Figura", alinhamento=c, espaco=1.0, junto=True)
    estilo(doc, "Fonte", tamanho=10, alinhamento=c, espaco=1.0, antes=4, depois=12)
    estilo(doc, "Referencias", alinhamento=e, espaco=1.0, depois=12)
    estilo(doc, "Source Code", tamanho=8, alinhamento=e, espaco=1.0, fonte="Courier New", antes=6, depois=6)
    try:
        doc.styles["Verbatim Char"].font.name = "Courier New"
        doc.styles["Verbatim Char"].font.size = Pt(10)
    except KeyError:
        pass
    estilo(doc, "TOC Heading", negrito=True, alinhamento=c, caixa_alta=True)
    # sumário: mesmo destaque dos títulos; listas de ilustrações e quadros (nível 4): texto normal
    for i, (neg, alta) in enumerate([(True, True), (False, True), (True, False), (False, False)], start=1):
        estilo(doc, f"toc {i}", negrito=neg, caixa_alta=alta, alinhamento=e, recuo_esq=Cm(0))
    sec = doc.sections[0]
    sec.page_height, sec.page_width = Cm(29.7), Cm(21.0)
    sec.top_margin, sec.left_margin = Cm(3), Cm(3)
    sec.bottom_margin, sec.right_margin = Cm(2), Cm(2)
    sec.header_distance = Cm(2)
    doc.save(destino)


def campo_pagina(paragrafo):
    paragrafo.alignment = WD_ALIGN_PARAGRAPH.RIGHT
    run = paragrafo.add_run()
    for tipo, texto in (("begin", None), (None, "PAGE"), ("end", None)):
        if tipo:
            el = OxmlElement("w:fldChar")
            el.set(qn("w:fldCharType"), tipo)
        else:
            el = OxmlElement("w:instrText")
            el.set(qn("xml:space"), "preserve")
            el.text = texto
        run._r.append(el)
    run.font.size = Pt(10)
    run.font.name = FONTE


def bordas(tbl, lados):
    pr = tbl.tblPr
    for velho in pr.findall(qn("w:tblBorders")):
        pr.remove(velho)
    el = OxmlElement("w:tblBorders")
    for lado in ("top", "left", "bottom", "right", "insideH", "insideV"):
        b = OxmlElement(f"w:{lado}")
        if lado in lados:
            b.set(qn("w:val"), "single")
            b.set(qn("w:sz"), "6" if lado in ("top", "bottom") else "4")
            b.set(qn("w:color"), "000000")
        else:
            b.set(qn("w:val"), "nil")
        el.append(b)
    pr.append(el)


def larguras_proporcionais(t):
    """Distribui a largura da mancha (16 cm) entre as colunas conforme o tamanho do conteúdo."""
    total = 9072  # 16 cm em twips
    ncol = len(t.columns)
    pesos = []
    for c in range(ncol):
        textos = [linha.cells[c].text for linha in t.rows if c < len(linha.cells)]
        maior = max((len(x) for x in textos), default=1)
        # endereços longos quebram nas barras; não deixam a coluna dominar a tabela
        palavra = max((min(len(p), 22) for x in textos for p in x.split()), default=1)
        pesos.append(max(min(maior, 48), palavra * 1.7 + 2, 8))
    soma = sum(pesos)
    larg = [int(total * p / soma) for p in pesos]
    grade = t._tbl.tblGrid
    for gc, w in zip(grade.findall(qn("w:gridCol")), larg):
        gc.set(qn("w:w"), str(w))
    for linha in t.rows:
        for c, cel in enumerate(linha.cells[:ncol]):
            tcpr = cel._tc.get_or_add_tcPr()
            for velho in tcpr.findall(qn("w:tcW")):
                tcpr.remove(velho)
            tcw = OxmlElement("w:tcW")
            tcw.set(qn("w:w"), str(larg[c]))
            tcw.set(qn("w:type"), "dxa")
            tcpr.insert(0, tcw)


def ajustar(docx: Path):
    """Pós-processamento: títulos, quebra de seção da numeração, tabelas e quadros."""
    doc = Document(docx)

    # 1) um espaço (não tabulação) entre indicativo numérico e título; títulos sem indicativo centralizados
    primeiro_h1 = None
    for p in doc.paragraphs:
        nome = p.style.name if p.style is not None else ""
        if not nome.startswith("Heading"):
            continue
        tem_numero = bool(p._p.xpath('./w:r/w:rPr/w:rStyle[@w:val="SectionNumber"]'))
        for r in p._p.findall(qn("w:r")):
            tab = r.find(qn("w:tab"))
            if tab is not None and r.find(qn("w:t")) is None:
                r.remove(tab)
                t = OxmlElement("w:t")
                t.set(qn("xml:space"), "preserve")
                t.text = " "
                r.append(t)
        if nome == "Heading 1":
            primeiro_h1 = primeiro_h1 or p
            if not tem_numero:
                p.alignment = WD_ALIGN_PARAGRAPH.CENTER

    # 2) fim dos pré-textuais: quebra de seção; a numeração aparece a partir da primeira página textual
    marca = next((p for p in doc.paragraphs if p.text.strip() == MARCA_FIM_PRE), None)
    if marca is not None:
        for r in list(marca._p.findall(qn("w:r"))):
            marca._p.remove(r)
        sect = copy.deepcopy(doc.element.body.find(qn("w:sectPr")))
        for filho in list(sect):
            if filho.tag in (qn("w:headerReference"), qn("w:footerReference"), qn("w:type"), qn("w:pgNumType"),
                             qn("w:titlePg")):
                sect.remove(filho)
        num = OxmlElement("w:pgNumType")
        num.set(qn("w:start"), "0")  # a capa não é contada
        sect.append(num)
        marca._p.get_or_add_pPr().append(sect)
        if primeiro_h1 is not None:  # a quebra de seção já começa a página
            pb = OxmlElement("w:pageBreakBefore")
            pb.set(qn("w:val"), "0")
            ppr = primeiro_h1._p.get_or_add_pPr()
            ppr.insert(1, pb)
        doc.save(docx)
        doc = Document(docx)
        pre, texto = doc.sections[0], doc.sections[1]
        pre.header.is_linked_to_previous = False
        texto.header.is_linked_to_previous = False
        campo_pagina(texto.header.paragraphs[0] if texto.header.paragraphs else texto.header.add_paragraph())
    else:
        # documento sem elementos pré-textuais (manual): só a capa fica sozinha; as seções seguem em sequência
        for p in doc.paragraphs:
            if p.style is not None and p.style.name == "Heading 1" and p is not primeiro_h1:
                pb = OxmlElement("w:pageBreakBefore")
                pb.set(qn("w:val"), "0")
                p._p.get_or_add_pPr().insert(1, pb)
                p.paragraph_format.space_before = Pt(24)
        sec = doc.sections[0]
        sec.different_first_page_header_footer = True
        campo_pagina(sec.header.paragraphs[0] if sec.header.paragraphs else sec.header.add_paragraph())

    # 3) tabelas (IBGE: sem traços verticais; traços no topo, sob o cabeçalho e no fim) e quadros (fechados)
    anterior = None
    for el in doc.element.body.iterchildren():
        if el.tag == qn("w:p"):
            st = el.xpath("string(./w:pPr/w:pStyle/@w:val)")
            if el.xpath("string(.)").strip():
                anterior = st
        elif el.tag == qn("w:tbl"):
            t = Table(el, doc._body)
            if anterior and anterior.startswith("LegendaTabela"):
                bordas(el, ("top", "bottom"))
                for cel in t.rows[0].cells:
                    tcpr = cel._tc.get_or_add_tcPr()
                    b = OxmlElement("w:tcBorders")
                    base = OxmlElement("w:bottom")
                    base.set(qn("w:val"), "single")
                    base.set(qn("w:sz"), "4")
                    base.set(qn("w:color"), "000000")
                    b.append(base)
                    tcpr.append(b)
            else:
                bordas(el, ("top", "left", "bottom", "right", "insideH", "insideV"))
            for linha in t.rows:
                for cel in linha.cells:
                    for par in cel.paragraphs:
                        par.paragraph_format.first_line_indent = Cm(0)
                        par.paragraph_format.line_spacing = 1.0
                        # inclui os runs dentro de hiperlinks (par.runs não os alcança)
                        for r in par._p.iter(qn("w:r")):
                            rpr = r.find(qn("w:rPr"))
                            if rpr is None:
                                rpr = OxmlElement("w:rPr")
                                r.insert(0, rpr)
                            for velho in rpr.findall(qn("w:sz")) + rpr.findall(qn("w:szCs")):
                                rpr.remove(velho)
                            depois = {qn(x) for x in ("w:highlight", "w:u", "w:effect", "w:bdr", "w:shd",
                                      "w:fitText", "w:vertAlign", "w:rtl", "w:cs", "w:em", "w:lang",
                                      "w:eastAsianLayout", "w:specVanish", "w:oMath")}
                            ref = next((c for c in rpr if c.tag in depois), None)
                            for tag in ("w:sz", "w:szCs"):
                                e = OxmlElement(tag)
                                e.set(qn("w:val"), "20")
                                if ref is None:
                                    rpr.append(e)
                                else:
                                    ref.addprevious(e)
            # largura total da mancha, colunas proporcionais ao conteúdo
            pr = el.tblPr
            for velho in pr.findall(qn("w:tblW")) + pr.findall(qn("w:tblLayout")):
                pr.remove(velho)
            largura = OxmlElement("w:tblW")
            largura.set(qn("w:type"), "dxa")
            largura.set(qn("w:w"), "9072")
            pr.append(largura)
            larguras_proporcionais(t)
            if t.rows:  # cabeçalho repetido quando o quadro passa de página
                t.rows[0]._tr.get_or_add_trPr().append(OxmlElement("w:tblHeader"))
            anterior = None
    doc.save(docx)


def para_pdf(docx: Path):
    """Abre o DOCX no LibreOffice, atualiza sumário e listas e exporta o PDF."""
    import uno
    from com.sun.star.beans import PropertyValue

    proc = subprocess.Popen(["soffice", "--headless", "--norestore",
                             "--accept=socket,host=127.0.0.1,port=2083;urp;"],
                            stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    desktop = None
    try:
        local = uno.getComponentContext()
        resolver = local.ServiceManager.createInstanceWithContext("com.sun.star.bridge.UnoUrlResolver", local)
        for _ in range(60):
            try:
                ctx = resolver.resolve("uno:socket,host=127.0.0.1,port=2083;urp;StarOffice.ComponentContext")
                break
            except Exception:
                time.sleep(0.5)
        desktop = ctx.ServiceManager.createInstanceWithContext("com.sun.star.frame.Desktop", ctx)

        def prop(nome, valor):
            p = PropertyValue()
            p.Name, p.Value = nome, valor
            return p

        doc = desktop.loadComponentFromURL(docx.as_uri(), "_blank", 0, (prop("Hidden", True),))
        indices = doc.getDocumentIndexes()
        if indices.getCount() == 0:
            # se o campo do Word não virar índice no LibreOffice, cria os índices no lugar dos avisos
            for aviso, estilo_lista in (("Atualize este campo para gerar o sumário.", None),
                                        ("Atualize este campo para gerar a lista de ilustrações.", "Legenda Figura"),
                                        ("Atualize este campo para gerar a lista de quadros.", "Legenda Quadro"),
                                        ("Atualize este campo para gerar a lista de tabelas.", "Legenda Tabela")):
                busca = doc.createSearchDescriptor()
                busca.SearchString = aviso
                achado = doc.findFirst(busca)
                if achado is None:
                    continue
                indice = doc.createInstance("com.sun.star.text.ContentIndex")
                indice.Title = ""
                if estilo_lista is None:
                    indice.CreateFromOutline = True
                    indice.Level = 3
                else:
                    indice.CreateFromOutline = False
                    indice.CreateFromLevelParagraphStyles = True
                    niveis = indice.LevelParagraphStyles
                    niveis.replaceByIndex(3, (estilo_lista,))
                    indice.LevelParagraphStyles = niveis
                    indice.Level = 4
                achado.setString("")
                achado.getText().insertTextContent(achado, indice, False)
            indices = doc.getDocumentIndexes()
        for _ in range(2):  # duas vezes: o próprio sumário muda a paginação
            for i in range(indices.getCount()):
                indices.getByIndex(i).update()
        doc.storeToURL(docx.with_suffix(".pdf").as_uri(), (prop("FilterName", "writer_pdf_Export"),))
        doc.close(True)
    finally:
        try:
            if desktop is not None:
                desktop.terminate()
        except Exception:
            pass
        proc.wait(timeout=60)


def gerar(md: Path, referencia: Path):
    docx = md.with_suffix(".docx")
    subprocess.run(["pandoc", str(md.name), "-o", str(docx.name), "--reference-doc", str(referencia),
                    "--resource-path", ".", "-f", "markdown", "--number-sections", "--highlight-style", "monochrome",
                    "--lua-filter", str(FILTRO)],
                   check=True, cwd=md.parent)
    ajustar(docx)
    para_pdf(docx)
    print("gerado:", docx.relative_to(RAIZ), "e", docx.with_suffix(".pdf").relative_to(RAIZ))


if __name__ == "__main__":
    for exe in ("pandoc", "soffice"):
        if not shutil.which(exe):
            sys.exit(f"falta {exe} no PATH")
    ref = AQUI / ".reference-abnt.docx"
    criar_referencia(ref)
    alvo = [Path(a).resolve() for a in sys.argv[1:]] or DOCUMENTOS
    try:
        for md in alvo:
            gerar(md, ref)
    finally:
        ref.unlink()
