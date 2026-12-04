#!/usr/bin/env python3
"""Monta entregas/ENTREGA_FINAL/ com os seis produtos e a apresentação, e gera o ZIP.

Uso: python scripts/montar_entrega_final.py
Saída: entregas/ENTREGA_FINAL/ (pastas 01 a 07; o LEIA-ME-ENTREGA.md fica como está)
       entregas/ENTREGA_FINAL.zip (não versionado; ver .gitignore)

Rode depois de regerar os documentos (gerar_documentos.py, gerar-slides.js,
gerar-empreendedorismo.js, gerar_marca.py e gerar_roteiro_pdf.py). O script só copia
arquivos já prontos: não inclui banco de dados, credenciais, caches nem arquivos temporários.
"""
import shutil
import zipfile
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
E = RAIZ / "entregas"
FINAL = E / "ENTREGA_FINAL"
ZIP = E / "ENTREGA_FINAL.zip"
API = RAIZ / "api" / "src"
PACOTE = "br/com/museudosoftware"

# destino (relativo a ENTREGA_FINAL) -> origem (relativa à raiz do repositório)
ARQUIVOS = {
    "01-construcao-de-software/construcao-de-software-ii.pdf": "entregas/construcao-software/construcao-de-software-ii.pdf",
    "01-construcao-de-software/construcao-de-software-ii.docx": "entregas/construcao-software/construcao-de-software-ii.docx",
    "01-construcao-de-software/construcao-de-software-ii.md": "entregas/construcao-software/construcao-de-software-ii.md",
    "01-construcao-de-software/img/uso-apos-demonstracao.png": "entregas/construcao-software/img/uso-apos-demonstracao.png",
    "01-construcao-de-software/README.md": "README.md",
    "01-construcao-de-software/documentacao-tecnica/api.md": "docs/api.md",
    "01-construcao-de-software/documentacao-tecnica/arquitetura.md": "docs/arquitetura.md",
    "01-construcao-de-software/documentacao-tecnica/modelo-de-dados.md": "docs/modelo-de-dados.md",
    "01-construcao-de-software/documentacao-tecnica/mobile-pwa.md": "docs/mobile-pwa.md",
    "01-construcao-de-software/documentacao-tecnica/testes.md": "docs/testes.md",
    "01-construcao-de-software/evidencias/demonstracao-interacoes-2026-12-04.txt": "docs/evidencias/demonstracao-interacoes-2026-12-04.txt",
    "01-construcao-de-software/evidencias/comparacao-h2-postgres-2026-12-03.txt": "docs/evidencias/comparacao-h2-postgres-2026-12-03.txt",

    "02-teste-de-software/testes-de-unidade.pdf": "entregas/teste-de-software/testes-de-unidade.pdf",
    "02-teste-de-software/testes-de-unidade.docx": "entregas/teste-de-software/testes-de-unidade.docx",
    "02-teste-de-software/testes-de-unidade.md": "entregas/teste-de-software/testes-de-unidade.md",
    "02-teste-de-software/codigo/InteracaoServiceTest.java": f"api/src/test/java/{PACOTE}/servico/InteracaoServiceTest.java",
    "02-teste-de-software/codigo/InteracaoService.java": f"api/src/main/java/{PACOTE}/servico/InteracaoService.java",
    "02-teste-de-software/evidencias/cobertura-api-2026-12-03.csv": "docs/evidencias/cobertura-api-2026-12-03.csv",

    "03-ihc/projeto-de-interacao.pdf": "entregas/ihc/projeto-de-interacao.pdf",
    "03-ihc/projeto-de-interacao.docx": "entregas/ihc/projeto-de-interacao.docx",
    "03-ihc/projeto-de-interacao.md": "entregas/ihc/projeto-de-interacao.md",

    "04-analise-de-algoritmos/relatorio-tecnico.pdf": "entregas/analise-algoritmos/relatorio-tecnico.pdf",
    "04-analise-de-algoritmos/relatorio-tecnico.docx": "entregas/analise-algoritmos/relatorio-tecnico.docx",
    "04-analise-de-algoritmos/relatorio-tecnico.md": "entregas/analise-algoritmos/relatorio-tecnico.md",
    "04-analise-de-algoritmos/grafico-tempos.png": "entregas/analise-algoritmos/grafico-tempos.png",

    "05-paradigmas-de-programacao/paradigmas-de-programacao.pdf": "entregas/paradigmas-programacao/paradigmas-de-programacao.pdf",
    "05-paradigmas-de-programacao/paradigmas-de-programacao.docx": "entregas/paradigmas-programacao/paradigmas-de-programacao.docx",
    "05-paradigmas-de-programacao/paradigmas-de-programacao.md": "entregas/paradigmas-programacao/paradigmas-de-programacao.md",

    "06-empreendedorismo/1-canvas/bmc.pdf": "entregas/empreendedorismo/bmc.pdf",
    "06-empreendedorismo/1-canvas/bmc.pptx": "entregas/empreendedorismo/bmc.pptx",
    "06-empreendedorismo/1-canvas/bmc.png": "entregas/empreendedorismo/img/bmc.png",
    "06-empreendedorismo/2-marca/manual-da-marca.pdf": "entregas/empreendedorismo/manual-da-marca.pdf",
    "06-empreendedorismo/2-marca/manual-da-marca.docx": "entregas/empreendedorismo/manual-da-marca.docx",
    "06-empreendedorismo/2-marca/manual-da-marca.md": "entregas/empreendedorismo/manual-da-marca.md",
    "06-empreendedorismo/2-marca/img/marca-versoes.png": "entregas/empreendedorismo/img/marca-versoes.png",
    "06-empreendedorismo/2-marca/img/logo-claro.png": "entregas/empreendedorismo/img/logo-claro.png",
    "06-empreendedorismo/3-persona/persona.pdf": "entregas/empreendedorismo/persona.pdf",
    "06-empreendedorismo/3-persona/persona.pptx": "entregas/empreendedorismo/persona.pptx",
    "06-empreendedorismo/3-persona/persona-larissa.png": "entregas/empreendedorismo/img/persona-larissa.png",
    "06-empreendedorismo/3-persona/persona-estudos.png": "entregas/empreendedorismo/img/persona-estudos.png",
    "06-empreendedorismo/4-consolidado/empreendedorismo.pdf": "entregas/empreendedorismo/empreendedorismo.pdf",
    "06-empreendedorismo/4-consolidado/empreendedorismo.docx": "entregas/empreendedorismo/empreendedorismo.docx",
    "06-empreendedorismo/4-consolidado/empreendedorismo.md": "entregas/empreendedorismo/empreendedorismo.md",

    "07-apresentacao/apresentacao.pptx": "entregas/apresentacao/apresentacao.pptx",
    "07-apresentacao/apresentacao.pdf": "entregas/apresentacao/apresentacao.pdf",
    "07-apresentacao/roteiro.pdf": "entregas/apresentacao/roteiro.pdf",
    "07-apresentacao/roteiro.md": "entregas/apresentacao/roteiro.md",
}

# pastas copiadas inteiras: destino -> origem
PASTAS = {
    "03-ihc/img": "entregas/ihc/img",
    "04-analise-de-algoritmos/experimento": "entregas/analise-algoritmos/experimento",
    "06-empreendedorismo/2-marca/arquivos": "entregas/empreendedorismo/marca",
    "06-empreendedorismo/4-consolidado/img": "entregas/empreendedorismo/img",
}

IGNORAR = {".DS_Store", "Thumbs.db", "__pycache__"}


def main() -> None:
    for nome in [p for p in FINAL.iterdir()] if FINAL.exists() else []:
        if nome.is_dir():
            shutil.rmtree(nome)          # recria só as pastas 01 a 07; o LEIA-ME fica
    FINAL.mkdir(parents=True, exist_ok=True)
    for destino, origem in ARQUIVOS.items():
        alvo = FINAL / destino
        alvo.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(RAIZ / origem, alvo)
    for destino, origem in PASTAS.items():
        shutil.copytree(RAIZ / origem, FINAL / destino, ignore=shutil.ignore_patterns(*IGNORAR))

    if ZIP.exists():
        ZIP.unlink()
    with zipfile.ZipFile(ZIP, "w", zipfile.ZIP_DEFLATED) as z:
        for arq in sorted(FINAL.rglob("*")):
            if arq.is_file() and arq.name not in IGNORAR:
                z.write(arq, Path("ENTREGA_FINAL") / arq.relative_to(FINAL))
    n = sum(1 for a in FINAL.rglob("*") if a.is_file())
    print(f"{n} arquivos em {FINAL.relative_to(RAIZ)}; pacote: {ZIP.relative_to(RAIZ)} ({ZIP.stat().st_size // 1024} KB)")


if __name__ == "__main__":
    main()
