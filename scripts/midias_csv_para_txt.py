#!/usr/bin/env python3
"""Converte a aba "Midias" da planilha (baixada como CSV) em conteudo/midias.txt.

Uso: python3 scripts/midias_csv_para_txt.py caminho/para/Midias.csv
Depois: python3 scripts/gerar_textos.py
"""
import csv
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
SAIDA = RAIZ / "conteudo" / "midias.txt"
COLUNAS = 12
CABECALHO = (
    "# Exportacao da aba Midias da planilha (fonte: planilha de pesquisa). Campos separados por \" || \".\n"
    "# verbete (slug) || ordem || titulo || url da imagem || pagina de origem || autor ou instituicao || "
    "licenca ou situacao || credito exibido || legenda || texto alternativo || provisoria || observacao\n"
    "# Provisoria = Sim: imagem protegida, uso academico interno; substituir antes de qualquer publicacao.\n"
)


def limpar(valor):
    texto = (valor or "").replace("\n", " ").strip()
    if "||" in texto:
        sys.exit(f"o texto nao pode conter '||': {texto[:60]}")
    if texto.endswith(".0") and texto[:-2].isdigit():  # ordem lida como 1.0
        texto = texto[:-2]
    return texto


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    with open(sys.argv[1], encoding="utf-8-sig", newline="") as f:
        linhas = list(csv.reader(f))
    corpo = [l for l in linhas[1:] if any(c.strip() for c in l)]
    saida = []
    for n, l in enumerate(corpo, 2):
        l = (l + [""] * COLUNAS)[:COLUNAS]
        if not l[0].strip():
            sys.exit(f"linha {n} da planilha sem verbete")
        saida.append(" || ".join(limpar(c) for c in l))
    SAIDA.write_text(CABECALHO + "\n".join(saida) + "\n", encoding="utf-8", newline="\n")
    print(f"{SAIDA.name}: {len(saida)} imagens")


if __name__ == "__main__":
    main()
