"""Gera o gráfico e a tabela de razões a partir de resultados.csv (dados medidos por Ordenacao.java)."""
import csv
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

AQUI = Path(__file__).parent
linhas = [l for l in (AQUI / "resultados.csv").read_text(encoding="utf-8").splitlines() if not l.startswith("#")]
dados = {}
for r in csv.DictReader(linhas):
    dados.setdefault(r["algoritmo"], []).append((int(r["n"]), float(r["mediana_ms"])))

nomes = {"insercao": "Inserção — O(n²)", "intercalacao": "Intercalação (merge sort) — O(n log n)"}
fig, ax = plt.subplots(figsize=(7, 4.2), dpi=200)
for alg, marcador in (("insercao", "o"), ("intercalacao", "s")):
    xs, ys = zip(*dados[alg])
    ax.plot(xs, ys, marker=marcador, label=nomes[alg])
ax.set_xscale("log", base=2)
ax.set_yscale("log")
ax.set_xlabel("Tamanho da entrada n (escala logarítmica)")
ax.set_ylabel("Tempo mediano (ms, escala logarítmica)")
ax.grid(True, which="both", alpha=0.3)
ax.legend()
fig.tight_layout()
fig.savefig(AQUI / "grafico-tempos.png")

# razões entre tamanhos consecutivos (n dobra a cada linha) e entre os algoritmos
print("n;insercao_ms;intercalacao_ms;razao_insercao;razao_intercalacao;insercao/intercalacao")
ant = None
for (n, ti), (_, tm) in zip(dados["insercao"], dados["intercalacao"]):
    ri = f"{ti / ant[0]:.2f}" if ant else "-"
    rm = f"{tm / ant[1]:.2f}" if ant else "-"
    print(f"{n};{ti:.3f};{tm:.3f};{ri};{rm};{ti / tm:.1f}")
    ant = (ti, tm)
