#!/usr/bin/env python3
"""Converte uma aba da planilha de pesquisa (baixada como CSV) no arquivo correspondente de conteudo/.

Uso:
  python3 scripts/planilha_csv_para_txt.py Eventos caminho/Eventos.csv
  python3 scripts/planilha_csv_para_txt.py Relacoes caminho/Relacoes.csv
  (abas: Eventos, Personagens, Tecnologias, Exposicoes, Relacoes; a aba Midias usa midias_csv_para_txt.py)
Depois: python3 scripts/gerar_acervo.py && python3 scripts/gerar_textos.py

A coluna de observacao interna de cada aba nao e exportada. Na aba Eventos, as colunas J a M
(slug, ano final, data aproximada, nota sobre a data) alimentam a cronologia do acervo.
"""
import csv
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent

ABAS = {
    "Eventos": ("eventos.txt", list("ABCDEFGH") + list("JKLM"), (
        "# Exportacao da aba Eventos da planilha de pesquisa (colunas A-H e J-M; a coluna I, observacao interna, fica de fora).\n"
        "# periodo || data || titulo || resumo || brasil || tipo || fontes || prioridade || slug || ano final || data aproximada || nota sobre a data\n")),
    "Personagens": ("personagens.txt", list("ABCDEFGHI"), (
        "# Exportacao da aba Personagens da planilha (sem a coluna Observacao, que e interna). Separador \" || \".\n"
        "# slug || nome || tipo || nascimento || falecimento || pais || papel || eventos || fonte\n")),
    "Tecnologias": ("tecnologias.txt", list("ABCDEFGH"), (
        "# Exportacao da aba Tecnologias da planilha (sem a coluna Observacao, que e interna). Separador \" || \".\n"
        "# slug || nome || categoria || ano || descricao || brasil || eventos || fonte\n")),
    "Exposicoes": ("exposicoes.txt", list("ABCDE"), (
        "# Exportacao da aba Exposicoes da planilha (sem a coluna Observacao). Separador \" || \".\n"
        "# ordem || slug || titulo || descricao || eventos (na ordem de exibicao)\n")),
    "Relacoes": ("relacoes.txt", list("ABCD"), (
        "# Exportacao da aba Relacoes da planilha. Ficam de fora as relacoes marcadas como \"proposta pelo projeto\"\n"
        "# na coluna E, ate serem confirmadas em fonte. Separador \" || \".\n"
        "# evento A || tipo de relacao || evento B || base da relacao\n")),
}


def limpar(valor):
    texto = (valor or "").replace("\n", " ").strip()
    if "||" in texto:
        sys.exit(f"o texto nao pode conter '||': {texto[:60]}")
    if texto.endswith(".0") and texto[:-2].isdigit():  # numero lido como 1.0
        texto = texto[:-2]
    return texto


def main():
    if len(sys.argv) != 3 or sys.argv[1] not in ABAS:
        sys.exit(__doc__)
    arquivo, colunas, cabecalho = ABAS[sys.argv[1]]
    indices = [ord(c) - ord("A") for c in colunas]
    with open(sys.argv[2], encoding="utf-8-sig", newline="") as f:
        linhas = list(csv.reader(f))[1:]
    saida = []
    for linha in linhas:
        if not any(c.strip() for c in linha):
            continue
        linha = linha + [""] * (26 - len(linha))
        if sys.argv[1] == "Relacoes" and "proposta pelo projeto" in (linha[4] or "").lower():
            continue
        valores = [limpar(linha[i]) for i in indices]
        if sys.argv[1] == "Eventos":
            valores[0] = valores[0].split(".")[0].strip()  # "4. Internet (1990–2010)" -> "4"
        saida.append(" || ".join(valores))
    (RAIZ / "conteudo" / arquivo).write_text(cabecalho + "\n".join(saida) + "\n", encoding="utf-8", newline="\n")
    print(f"{len(saida)} linhas -> conteudo/{arquivo}")


if __name__ == "__main__":
    main()
