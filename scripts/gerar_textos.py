#!/usr/bin/env python3
"""Gera a migracao repetivel R__textos_e_midias.sql a partir de:

  conteudo/midias.txt        exportacao da aba "Midias" da planilha (12 colunas, campos separados por " || "):
                             verbete || ordem || titulo || url da imagem || pagina de origem || autor ou instituicao ||
                             licenca ou situacao || credito exibido || legenda || texto alternativo || provisoria || observacao
  conteudo/textos/<slug>.md  texto ampliado de cada verbete (secao "@@ fontes" + secao "@@ texto")

Por ser repetivel (R__), o Flyway reaplica o arquivo sempre que ele muda: nao e preciso apagar api/data.
Uso: python3 scripts/gerar_textos.py
"""
import re
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
CONTEUDO = RAIZ / "conteudo"
V3 = RAIZ / "api/src/main/resources/db/migration/V3__conteudo_inicial.sql"
SAIDA = RAIZ / "api/src/main/resources/db/migration/R__textos_e_midias.sql"
SEP = " || "
ACESSO = "2026-11-27"


def sql(v):
    if v is None or v == "":
        return "NULL"
    return "'" + str(v).replace("'", "''") + "'"


def slugs_existentes():
    texto = V3.read_text(encoding="utf-8")
    return set(re.findall(r"INSERT INTO evento \(.*?\) VALUES \(.*?\), \(.*?\), '([a-z0-9-]+)'", texto))


def linhas(caminho):
    for n, linha in enumerate(caminho.read_text(encoding="utf-8").splitlines(), 1):
        if linha.strip() and not linha.startswith("#"):
            yield n, linha


def ler_midias(slugs):
    midias = {}
    for n, linha in linhas(CONTEUDO / "midias.txt"):
        campos = [c.strip() for c in re.split(r"\s*\|\|\s*", linha.strip())]
        if len(campos) == 11:  # observacao vazia no fim da linha
            campos.append("")
        if len(campos) != 12:
            sys.exit(f"midias.txt:{n}: esperados 12 campos, vieram {len(campos)}")
        slug, ordem, _titulo, url, origem, _autor, licenca, credito, legenda, alt, provisoria, _obs = campos
        if slug not in slugs:
            sys.exit(f"midias.txt:{n}: verbete inexistente '{slug}'")
        if not alt:
            sys.exit(f"midias.txt:{n}: texto alternativo obrigatorio")
        if not url.startswith("https://") or not origem.startswith("https://"):
            sys.exit(f"midias.txt:{n}: url da imagem e pagina de origem devem ser https")
        midias.setdefault(slug, []).append(
            dict(ordem=int(ordem), url=url, legenda=legenda, alt=alt, credito=credito,
                 licenca=licenca, origem=origem, provisoria=provisoria.lower().startswith("s")))
    for lista in midias.values():
        lista.sort(key=lambda m: m["ordem"])
    return midias


def ler_texto(caminho):
    partes = re.split(r"^@@ (\w+)\s*$", caminho.read_text(encoding="utf-8"), flags=re.M)
    secoes = {partes[i]: partes[i + 1].strip() for i in range(1, len(partes) - 1, 2)}
    if "texto" not in secoes:
        sys.exit(f"{caminho.name}: falta a secao '@@ texto'")
    fontes = []
    for linha in secoes.get("fontes", "").splitlines():
        if linha.strip():
            campos = [c.strip() for c in re.split(r"\s*\|\|\s*", linha.strip())]
            if len(campos) != 5:
                sys.exit(f"{caminho.name}: fonte com {len(campos)} campos (esperados 5): {linha}")
            fontes.append(campos)
    return secoes["texto"], fontes


def main():
    slugs = slugs_existentes()
    midias = ler_midias(slugs)
    saida = [
        "-- GERADO por scripts/gerar_textos.py a partir de conteudo/textos/*.md e conteudo/midias.txt.",
        "-- Nao edite a mao. Migracao repetivel: o Flyway a reaplica quando o conteudo muda.",
        "DELETE FROM midia;",
        "DELETE FROM evento_fonte WHERE fonte_id IN (SELECT id FROM fonte WHERE origem = 'texto');",
        "DELETE FROM fonte WHERE origem = 'texto';",
        "UPDATE evento SET texto = NULL;",
        "",
    ]
    total_textos = 0
    for arq in sorted((CONTEUDO / "textos").glob("*.md")):
        slug = arq.stem
        if slug not in slugs:
            sys.exit(f"{arq.name}: verbete inexistente '{slug}'")
        texto, fontes = ler_texto(arq)
        n_imgs = len(midias.get(slug, []))
        for ref in re.findall(r"\[\[imagem (\d+)\]\]", texto):
            if not 1 <= int(ref) <= n_imgs:
                sys.exit(f"{arq.name}: [[imagem {ref}]] nao existe ({n_imgs} imagens em midias.txt)")
        for ref in re.findall(r"\]\(/evento/([a-z0-9-]+)\)", texto):
            if ref not in slugs:
                sys.exit(f"{arq.name}: link para verbete inexistente '/evento/{ref}'")
        total_textos += 1
        saida.append(f"-- {slug}")
        saida.append(f"UPDATE evento SET texto = {sql(texto)} WHERE slug = {sql(slug)};")
        for titulo, autores, tipo, ano, url in fontes:
            saida.append(
                "INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES "
                f"({sql(titulo)}, {sql(autores)}, {sql(tipo)}, {ano or 'NULL'}, {sql(url)}, DATE '{ACESSO}', 'texto');")
            saida.append(
                "INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f "
                f"WHERE e.slug = {sql(slug)} AND f.origem = 'texto' AND f.url = {sql(url)} GROUP BY e.id;")
        saida.append("")
    for slug, lista in sorted(midias.items()):
        for m in lista:
            saida.append(
                "INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) "
                f"SELECT 'IMAGEM', {sql(m['url'])}, {sql(m['legenda'])}, {sql(m['alt'])}, {sql(m['credito'])}, "
                f"{sql(m['licenca'])}, {sql(m['origem'])}, {m['ordem']}, {'TRUE' if m['provisoria'] else 'FALSE'}, id "
                f"FROM evento WHERE slug = {sql(slug)};")
    SAIDA.write_text("\n".join(saida) + "\n", encoding="utf-8")
    n_m = sum(len(v) for v in midias.values())
    n_p = sum(m["provisoria"] for v in midias.values() for m in v)
    print(f"{SAIDA.name}: {total_textos} textos, {n_m} imagens ({n_p} provisorias)")


if __name__ == "__main__":
    main()
