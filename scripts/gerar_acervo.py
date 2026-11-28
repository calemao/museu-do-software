#!/usr/bin/env python3
"""Gera a migracao repetivel R__acervo_e_cronologia.sql a partir de conteudo/*.txt (exportados da planilha).

A V3 (conteudo inicial) ja foi aplicada e nao pode mudar. Este script cuida de tudo o que veio depois:
  * cronologia de todos os eventos (colunas J-M da aba Eventos: slug, ano final, data aproximada, nota);
  * correcoes de datas, titulos e resumos feitas na planilha, aplicadas por UPDATE;
  * eventos, personagens, tecnologias, exposicoes e relacoes acrescentados depois da V3 (upsert idempotente).
A migracao roda antes de R__textos_e_midias (ordem alfabetica do Flyway), que depende dos eventos novos.

Uso: python3 scripts/gerar_acervo.py      (depois: python3 scripts/gerar_textos.py)
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gerar_seed as g  # noqa: E402

RAIZ = g.RAIZ
MIGRACOES = RAIZ / "api/src/main/resources/db/migration"
V3 = MIGRACOES / "V3__conteudo_inicial.sql"
SAIDA = MIGRACOES / "R__acervo_e_cronologia.sql"
ORIGEM = "acervo"  # fontes dos registros novos; apagadas e recriadas a cada execucao
FAIXA = {p[0]: (p[2], p[3]) for p in g.PERIODOS}


def slugs_da_v3(tabela):
    padrao = re.compile(rf"^INSERT INTO {tabela} \((?:periodo_id, eixo_id, )?slug.*?VALUES \((?:\(SELECT[^)]*\), \(SELECT[^)]*\), )?'([^']+)'", re.M)
    return padrao.findall(V3.read_text(encoding="utf-8"))


def pares_da_v3():
    texto = V3.read_text(encoding="utf-8")
    return set(re.findall(r"INSERT INTO evento_relacao .*?slug = '([^']+)'\).*?slug = '([^']+)'\)", texto))


def ano_final(exibicao, ano):
    m = re.match(r"^(\d{4})–(\d{4})$", exibicao)
    if m:
        return int(m[2])
    if re.match(r"^Anos \d{4}$", exibicao):
        return ano + 9
    return None


def ler_eventos():
    eventos, usados = [], set()
    v3 = slugs_da_v3("evento")
    for n, linha in enumerate(g.ler("eventos.txt")):
        linha = linha + [""] * (12 - len(linha))
        per, data, titulo, resumo, brasil, tipo, fontes_txt, prio, slug_, fim, aprox, nota = linha[:12]
        exib, ano, mes, dia, prec = g.parse_data(data)
        esperado = g.slug(titulo, 90)
        if esperado in usados:
            esperado = f"{esperado}-{ano}"
        usados.add(esperado)
        slug_ = slug_ or esperado
        if n < len(v3) and slug_ != v3[n]:
            sys.exit(f"linha {n + 2}: slug '{slug_}' diferente do aplicado na V3 ('{v3[n]}')")
        per_slug = g.PERIODO_POR_NUMERO[int(per)]
        ini, fim_per = FAIXA[per_slug]
        if (ini is not None and ano < ini) or (fim_per is not None and ano > fim_per):
            sys.exit(f"{slug_}: ano {ano} fora do periodo {per_slug} ({ini}-{fim_per})")
        fim_val = int(fim) if fim.strip() else ano_final(exib, ano)
        if fim_val is not None and fim_val < ano:
            sys.exit(f"{slug_}: ano final {fim_val} anterior ao inicial {ano}")
        if aprox == "Sim" and prec != "ANO":
            sys.exit(f"{slug_}: data aproximada nao pode ter mes ou dia")
        cat = g.CATEGORIA[tipo]
        eventos.append(dict(slug=slug_, titulo=titulo, resumo=resumo, periodo=per_slug, eixo=g.EIXO_DA_CATEGORIA[cat],
                            exib=exib, ano=ano, mes=mes, dia=dia, prec=prec, brasil=brasil == "Sim", cat=cat,
                            prio="NUCLEO" if prio == "Núcleo" else "RESERVA", fim=fim_val, aprox=aprox == "Sim",
                            nota=nota or None, fontes=fontes_txt, novo=slug_ not in v3))
    return eventos


def main():
    eventos = ler_eventos()
    por_titulo = [(e["slug"], None, None, e["titulo"]) for e in eventos]  # formato esperado por achar_evento
    novos = [e for e in eventos if e["novo"]]
    fontes = g.Fontes()
    out = ["-- GERADO por scripts/gerar_acervo.py a partir de conteudo/*.txt (planilha). Nao editar a mao.",
           "-- Idempotente: pode rodar quantas vezes o Flyway quiser. Nao apaga eventos nem interacoes.", ""]

    # fontes dos registros novos sao recriadas a cada execucao
    out += ["-- Fontes dos registros acrescentados depois da V3",
            f"DELETE FROM evento_fonte WHERE fonte_id IN (SELECT id FROM fonte WHERE origem = '{ORIGEM}');",
            f"DELETE FROM personagem_fonte WHERE fonte_id IN (SELECT id FROM fonte WHERE origem = '{ORIGEM}');",
            f"DELETE FROM tecnologia_fonte WHERE fonte_id IN (SELECT id FROM fonte WHERE origem = '{ORIGEM}');",
            f"DELETE FROM fonte WHERE origem = '{ORIGEM}';", ""]

    out.append("-- Eventos novos (insere se nao existir) e dados de todos os eventos (cronologia e correcoes)")
    for e in eventos:
        per = f"(SELECT id FROM periodo WHERE slug = {g.sql(e['periodo'])})"
        eixo = f"(SELECT id FROM eixo WHERE slug = {g.sql(e['eixo'])})"
        if e["novo"]:
            out.append(
                "INSERT INTO evento (periodo_id, eixo_id, slug, titulo, resumo, data_exibicao, ano, precisao, brasil, categoria, prioridade) "
                f"SELECT {per}, {eixo}, {g.sql(e['slug'])}, {g.sql(e['titulo'])}, {g.sql(e['resumo'])}, {g.sql(e['exib'])}, {e['ano']}, "
                f"{g.sql(e['prec'])}, {'TRUE' if e['brasil'] else 'FALSE'}, {g.sql(e['cat'])}, {g.sql(e['prio'])} "
                f"WHERE NOT EXISTS (SELECT 1 FROM evento WHERE slug = {g.sql(e['slug'])});")
        out.append(
            f"UPDATE evento SET periodo_id = {per}, eixo_id = {eixo}, titulo = {g.sql(e['titulo'])}, resumo = {g.sql(e['resumo'])}, "
            f"data_exibicao = {g.sql(e['exib'])}, ano = {e['ano']}, mes = {g.num(e['mes'])}, dia = {g.num(e['dia'])}, "
            f"precisao = {g.sql(e['prec'])}, brasil = {'TRUE' if e['brasil'] else 'FALSE'}, categoria = {g.sql(e['cat'])}, "
            f"prioridade = {g.sql(e['prio'])}, ano_fim = {g.num(e['fim'])}, data_aproximada = {'TRUE' if e['aprox'] else 'FALSE'}, "
            f"nota_data = {g.sql(e['nota'])} WHERE slug = {g.sql(e['slug'])};")
    ligacoes_fonte = [(e["slug"], fontes.registrar(e["fontes"])) for e in novos]

    # personagens e tecnologias: linhas novas (upsert) e ligacoes que envolvem registros novos
    slugs_novos = {e["slug"] for e in novos}
    blocos = {}
    for tabela, arquivo in (("personagem", "personagens.txt"), ("tecnologia", "tecnologias.txt")):
        v3 = set(slugs_da_v3(tabela))
        out += ["", f"-- {tabela.capitalize()}s acrescentados depois da V3 e ligacoes com eventos novos"]
        ligacoes, fontes_novas = [], []
        for linha in g.ler(arquivo):
            if tabela == "personagem":
                slug_, nome, tipo, nasc, fal, pais, papel, evs, fonte = linha
                cols = "slug, nome, tipo, ano_nascimento, ano_falecimento, pais, biografia"
                vals = (f"{g.sql(slug_)}, {g.sql(nome)}, {g.sql('PESSOA' if tipo == 'Pessoa' else 'ORGANIZACAO')}, "
                        f"{g.num(g.ano_de(nasc) if g.nulo_se_verificar(nasc) else None)}, "
                        f"{g.num(g.ano_de(fal) if g.nulo_se_verificar(fal) else None)}, {g.sql(g.nulo_se_verificar(pais))}, {g.sql(papel)}")
            else:
                slug_, nome, cat, ano, desc, _br, evs, fonte = linha
                cols = "slug, nome, categoria, ano_criacao, descricao"
                vals = f"{g.sql(slug_)}, {g.sql(nome)}, {g.sql(cat)}, {g.num(g.ano_de(ano))}, {g.sql(desc)}"
            novo = slug_ not in v3
            if novo:
                out.append(f"INSERT INTO {tabela} ({cols}) SELECT {vals} WHERE NOT EXISTS (SELECT 1 FROM {tabela} WHERE slug = {g.sql(slug_)});")
                fontes_novas.append((slug_, fontes.registrar(fonte)))
            for ev in dict.fromkeys(g.achar_evento(r, por_titulo) for r in evs.split("; ")):
                if novo or ev in slugs_novos:
                    ligacoes.append((ev, slug_))
        blocos[tabela] = (ligacoes, fontes_novas)
        alvo = " OR ".join(filter(None, [
            f"evento_id IN (SELECT id FROM evento WHERE slug IN ({', '.join(g.sql(s) for s in sorted(slugs_novos))}))" if slugs_novos else "",
            f"{tabela}_id IN (SELECT id FROM {tabela} WHERE slug IN ({', '.join(g.sql(s) for s, _ in fontes_novas)}))" if fontes_novas else ""]))
        if alvo:
            out.append(f"DELETE FROM evento_{tabela} WHERE {alvo};")
        for ev, slug_ in ligacoes:
            out.append(f"INSERT INTO evento_{tabela} (evento_id, {tabela}_id) VALUES "
                       f"((SELECT id FROM evento WHERE slug = {g.sql(ev)}), (SELECT id FROM {tabela} WHERE slug = {g.sql(slug_)}));")

    # exposicoes novas
    v3_expo = set(slugs_da_v3("exposicao"))
    out += ["", "-- Exposicoes acrescentadas depois da V3"]
    for ordem, slug_, titulo, desc, evs in g.ler("exposicoes.txt"):
        if slug_ in v3_expo:
            continue
        out.append(f"INSERT INTO exposicao (slug, titulo, descricao, ordem) SELECT {g.sql(slug_)}, {g.sql(titulo)}, {g.sql(desc)}, {int(ordem)} "
                   f"WHERE NOT EXISTS (SELECT 1 FROM exposicao WHERE slug = {g.sql(slug_)});")
        out.append(f"UPDATE exposicao SET titulo = {g.sql(titulo)}, descricao = {g.sql(desc)}, ordem = {int(ordem)} WHERE slug = {g.sql(slug_)};")
        out.append(f"DELETE FROM exposicao_evento WHERE exposicao_id = (SELECT id FROM exposicao WHERE slug = {g.sql(slug_)});")
        for pos, ev in enumerate(dict.fromkeys(g.achar_evento(r, por_titulo) for r in evs.split("; "))):
            out.append(f"INSERT INTO exposicao_evento (exposicao_id, evento_id, ordem) VALUES "
                       f"((SELECT id FROM exposicao WHERE slug = {g.sql(slug_)}), (SELECT id FROM evento WHERE slug = {g.sql(ev)}), {pos});")

    # relacoes novas (nos dois sentidos)
    pares = pares_da_v3()
    out += ["", "-- Relacoes acrescentadas depois da V3"]
    n_rel = 0
    for a_ref, tipo, b_ref, _base in g.ler("relacoes.txt"):
        a, b = g.achar_evento(a_ref, por_titulo), g.achar_evento(b_ref, por_titulo)
        if (a, b) in pares or (b, a) in pares:
            continue
        n_rel += 1
        for x, y in ((a, b), (b, a)):
            out.append(f"DELETE FROM evento_relacao WHERE evento_id = (SELECT id FROM evento WHERE slug = {g.sql(x)}) "
                       f"AND relacionado_id = (SELECT id FROM evento WHERE slug = {g.sql(y)});")
            out.append(f"INSERT INTO evento_relacao (evento_id, relacionado_id, tipo_relacao) VALUES "
                       f"((SELECT id FROM evento WHERE slug = {g.sql(x)}), (SELECT id FROM evento WHERE slug = {g.sql(y)}), {g.sql(tipo)});")

    # fontes dos registros novos
    out += ["", "-- Fontes (origem 'acervo') e ligacoes"]
    for chave in fontes.ordem:
        _, titulo, url = fontes.itens[chave]
        out.append(f"INSERT INTO fonte (titulo, url, acessado_em, origem) VALUES ({g.sql(titulo[:500])}, "
                   f"{g.sql(g.https(url)[:1000]) if url else 'NULL'}, DATE '2026-11-28', '{ORIGEM}');")

    def fonte_sub(fid):
        _, titulo, url = fontes.itens[fontes.ordem[fid - 1]]
        cond = f"url = {g.sql(g.https(url)[:1000])}" if url else "url IS NULL"
        return f"(SELECT id FROM fonte WHERE origem = '{ORIGEM}' AND titulo = {g.sql(titulo[:500])} AND {cond})"

    for slug_, fids in ligacoes_fonte:
        for fid in fids:
            out.append(f"INSERT INTO evento_fonte (evento_id, fonte_id) VALUES ((SELECT id FROM evento WHERE slug = {g.sql(slug_)}), {fonte_sub(fid)});")
    for tabela, (_, fontes_novas) in blocos.items():
        for slug_, fids in fontes_novas:
            for fid in fids:
                out.append(f"INSERT INTO {tabela}_fonte ({tabela}_id, fonte_id) VALUES ((SELECT id FROM {tabela} WHERE slug = {g.sql(slug_)}), {fonte_sub(fid)});")

    SAIDA.write_text("\n".join(out) + "\n", encoding="utf-8", newline="\n")
    print(f"{len(eventos)} eventos ({len(novos)} novos), {sum(1 for e in eventos if e['fim'])} intervalos, "
          f"{sum(1 for e in eventos if e['aprox'])} aproximados, {sum(1 for e in eventos if e['nota'])} notas de data, "
          f"{n_rel} relacoes novas, {len(fontes.ordem)} fontes -> {SAIDA.relative_to(RAIZ)}")


if __name__ == "__main__":
    main()
