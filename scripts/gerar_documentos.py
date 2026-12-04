#!/usr/bin/env python3
"""
Gera os documentos de entrega (DOCX editável + PDF) a partir dos arquivos Markdown de entregas/.

Formatação baseada nas normas ABNT: fonte Arial 12, espaçamento 1,5, texto justificado,
margens de 3 cm (superior e esquerda) e 2 cm (inferior e direita), numeração no canto superior direito.

Requisitos: pandoc, LibreOffice (soffice) e python-docx.
Uso (na raiz do repositório):  python scripts/gerar_documentos.py  [arquivo.md ...]
"""
import shutil
import subprocess
import sys
from pathlib import Path

from docx import Document
from docx.enum.section import WD_SECTION
from docx.enum.text import WD_ALIGN_PARAGRAPH, WD_LINE_SPACING
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Cm, Pt

AQUI = Path(__file__).resolve().parent.parent / "entregas"
DOCUMENTOS = [
    AQUI / "construcao-software" / "construcao-de-software-ii.md",
    AQUI / "teste-de-software" / "testes-de-unidade.md",
    AQUI / "ihc" / "projeto-de-interacao.md",
    AQUI / "analise-algoritmos" / "relatorio-tecnico.md",
    AQUI / "paradigmas-programacao" / "paradigmas-de-programacao.md",
    AQUI / "empreendedorismo" / "empreendedorismo.md",
    AQUI / "empreendedorismo" / "manual-da-marca.md",
]


def estilo(doc, nome, tamanho=12, negrito=False, alinhamento=None, recuo=None, espaco=1.5,
           antes=0, depois=0, recuo_esq=None, fonte="Arial", base_paragrafo=True):
    try:
        s = doc.styles[nome]
    except KeyError:
        s = doc.styles.add_style(nome, 1 if base_paragrafo else 2)
    s.font.name = fonte
    s.font.size = Pt(tamanho)
    s.font.bold = negrito
    pf = s.paragraph_format
    if alinhamento is not None:
        pf.alignment = alinhamento
    pf.first_line_indent = recuo
    if recuo_esq is not None:
        pf.left_indent = recuo_esq
    pf.line_spacing = espaco
    pf.space_before = Pt(antes)
    pf.space_after = Pt(depois)
    return s


def criar_referencia(destino: Path):
    """Cria o reference.docx que o pandoc usa como modelo de estilos."""
    destino.write_bytes(subprocess.run(["pandoc", "--print-default-data-file", "reference.docx"],
                                       check=True, capture_output=True).stdout)
    doc = Document(destino)
    j = WD_ALIGN_PARAGRAPH.JUSTIFY
    c = WD_ALIGN_PARAGRAPH.CENTER
    estilo(doc, "Normal", alinhamento=j)
    estilo(doc, "Body Text", alinhamento=j, recuo=Cm(1.25))
    estilo(doc, "First Paragraph", alinhamento=j, recuo=Cm(1.25))
    estilo(doc, "Compact", alinhamento=j)
    estilo(doc, "Title", tamanho=12, negrito=True, alinhamento=c)
    estilo(doc, "Subtitle", tamanho=12, alinhamento=c)
    estilo(doc, "Author", tamanho=12, alinhamento=c)
    estilo(doc, "Date", tamanho=12, alinhamento=c)
    for i, (tam, neg) in enumerate([(12, True), (12, True), (12, False), (12, False)], start=1):
        h = estilo(doc, f"Heading {i}", tamanho=tam, negrito=neg, alinhamento=WD_ALIGN_PARAGRAPH.LEFT,
                   antes=18 if i == 1 else 12, depois=12)
        h.font.color.rgb = None
        h.font.all_caps = i == 1
        h.font.italic = False
        h.paragraph_format.keep_with_next = True
        ppr = h.element.get_or_add_pPr()
        for velho in ppr.findall(qn("w:outlineLvl")):
            ppr.remove(velho)
        nivel = OxmlElement("w:outlineLvl")
        nivel.set(qn("w:val"), str(i - 1))
        ppr.append(nivel)  # sem isto o LibreOffice não põe o título no sumário
    estilo(doc, "Capa", alinhamento=c)
    estilo(doc, "Natureza", alinhamento=j, espaco=1.0, recuo_esq=Cm(8))
    estilo(doc, "Citacao", tamanho=10, alinhamento=j, espaco=1.0, recuo_esq=Cm(4), depois=12)
    estilo(doc, "Block Text", tamanho=10, alinhamento=j, espaco=1.0, recuo_esq=Cm(4), antes=6, depois=12)
    estilo(doc, "Legenda", tamanho=10, alinhamento=c, espaco=1.0, depois=6)
    estilo(doc, "Fonte", tamanho=10, alinhamento=c, espaco=1.0, depois=12)
    estilo(doc, "Image Caption", tamanho=10, alinhamento=c, espaco=1.0, depois=12)
    estilo(doc, "Table Caption", tamanho=10, alinhamento=c, espaco=1.0, depois=6)
    estilo(doc, "Referencias", alinhamento=WD_ALIGN_PARAGRAPH.LEFT, espaco=1.0, depois=12)
    estilo(doc, "Source Code", tamanho=9, alinhamento=WD_ALIGN_PARAGRAPH.LEFT, espaco=1.0,
           fonte="Courier New", base_paragrafo=True)
    for nome in ("Verbatim Char",):
        try:
            doc.styles[nome].font.name = "Courier New"
            doc.styles[nome].font.size = Pt(9)
        except KeyError:
            pass
    estilo(doc, "TOC Heading", negrito=True, alinhamento=c)
    sec = doc.sections[0]
    sec.page_height, sec.page_width = Cm(29.7), Cm(21.0)
    sec.top_margin, sec.left_margin = Cm(3), Cm(3)
    sec.bottom_margin, sec.right_margin = Cm(2), Cm(2)
    sec.header_distance = Cm(2)
    doc.save(destino)


def numerar_paginas(docx: Path):
    """Número da página no canto superior direito, a partir da primeira página após a capa."""
    doc = Document(docx)
    sec = doc.sections[0]
    sec.different_first_page_header_footer = True
    p = sec.header.paragraphs[0] if sec.header.paragraphs else sec.header.add_paragraph()
    p.alignment = WD_ALIGN_PARAGRAPH.RIGHT
    run = p.add_run()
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
    run.font.name = "Arial"
    # tabelas: bordas simples e texto menor
    for t in doc.tables:
        t.style = doc.styles["Table"] if "Table" in [s.name for s in doc.styles] else t.style
        tbl = t._tbl
        pr = tbl.tblPr
        bordas = OxmlElement("w:tblBorders")
        for lado in ("top", "left", "bottom", "right", "insideH", "insideV"):
            b = OxmlElement(f"w:{lado}")
            b.set(qn("w:val"), "single")
            b.set(qn("w:sz"), "4")
            b.set(qn("w:color"), "808080")
            bordas.append(b)
        pr.append(bordas)
        for linha in t.rows:
            for cel in linha.cells:
                for par in cel.paragraphs:
                    par.paragraph_format.first_line_indent = Cm(0)
                    par.paragraph_format.line_spacing = 1.0
                    for r in par.runs:
                        r.font.size = Pt(10)
    doc.save(docx)


def para_pdf(docx: Path):
    """Abre o DOCX no LibreOffice, atualiza o sumário e exporta o PDF."""
    try:
        import uno  # noqa: F401  (vem com o LibreOffice)
        from com.sun.star.beans import PropertyValue
    except ImportError:
        subprocess.run(["soffice", "--headless", "--convert-to", "pdf", "--outdir", str(docx.parent), str(docx)],
                       check=True, capture_output=True)
        print("  aviso: sem o módulo uno, o sumário do PDF pode ficar desatualizado")
        return
    import time
    import uno
    proc = subprocess.Popen(["soffice", "--headless", "--norestore",
                             "--accept=socket,host=127.0.0.1,port=2083;urp;"],
                            stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    try:
        resolver = uno.getComponentContext().ServiceManager.createInstanceWithContext(
            "com.sun.star.bridge.UnoUrlResolver", uno.getComponentContext())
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
            # o campo TOC vindo do Word nem sempre vira índice no LibreOffice: cria um no mesmo lugar
            busca = doc.createSearchDescriptor()
            busca.SearchString = "Atualize este campo para gerar o sumário."
            achado = doc.findFirst(busca)
            if achado is not None:
                indice = doc.createInstance("com.sun.star.text.ContentIndex")
                indice.CreateFromOutline = True
                indice.Level = 2
                indice.Title = ""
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
            desktop.terminate()
        except Exception:
            pass
        proc.wait(timeout=30)


def gerar(md: Path, referencia: Path):
    docx = md.with_suffix(".docx")
    subprocess.run(["pandoc", str(md.name), "-o", str(docx.name), "--reference-doc", str(referencia),
                    "--resource-path", ".", "-f", "markdown", "--number-sections"],
                   check=True, cwd=md.parent)
    numerar_paginas(docx)
    para_pdf(docx)
    print("gerado:", docx.relative_to(AQUI.parent), "e", docx.with_suffix(".pdf").relative_to(AQUI.parent))


if __name__ == "__main__":
    for exe in ("pandoc", "soffice"):
        if not shutil.which(exe):
            sys.exit(f"falta {exe} no PATH")
    ref = AQUI / ".reference-abnt.docx"
    criar_referencia(ref)
    alvo = [Path(a).resolve() for a in sys.argv[1:]] or DOCUMENTOS
    for md in alvo:
        gerar(md, ref)
    ref.unlink()
