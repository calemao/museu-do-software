#!/usr/bin/env python3
"""Gera a migracao Flyway V3 (conteudo inicial) a partir dos arquivos de conteudo/.

A V3 ja foi aplicada: o script so a reescreve com --forcar-v3 (nunca em banco existente).
O conteudo acrescentado depois dela e gerado por scripts/gerar_acervo.py.

Os arquivos conteudo/*.txt sao exportacoes das abas da planilha de pesquisa
(fonte unica de verdade). Uso: python scripts/gerar_seed.py
"""
import re
import sys
import unicodedata
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
SAIDA = RAIZ / "api/src/main/resources/db/migration/V3__conteudo_inicial.sql"
SEP = " || "
ACESSO = "2026-11-27"

PERIODOS = [
    ("primordios", "Primórdios", None, 1949, "Das ideias teóricas sobre programação e computação até o fim dos anos 1940.", 1),
    ("fundacao", "Fundação", 1950, 1969, "Linguagens de alto nível, primeiros sistemas operacionais e o nascimento da engenharia de software.", 2),
    ("expansao", "Expansão", 1970, 1989, "Computadores pessoais, software livre e a formação do mercado e da política de software no Brasil.", 3),
    ("internet", "Internet", 1990, 2009, "A web, o software livre em larga escala e a chegada da internet ao Brasil.", 4),
    ("era-digital", "Era Digital e IA", 2010, None, "Contêineres, plataformas digitais, dados pessoais e inteligência artificial generativa.", 5),
]
PERIODO_POR_NUMERO = {i + 1: p[0] for i, p in enumerate(PERIODOS)}

# categoria fechada (coluna "Tipo" da planilha -> codigo)
CATEGORIA = {
    "Algoritmo / marco teórico": "TEORIA", "Marco teórico": "TEORIA", "Arquitetura / documento": "TEORIA",
    "Evento / disciplina": "TEORIA", "Metodologia": "TEORIA", "Artigo científico / IA": "TEORIA",
    "Linguagem de programação": "LINGUAGEM",
    "Ferramenta / compilador": "FERRAMENTA", "Ferramenta / infraestrutura": "FERRAMENTA", "Ferramenta / busca": "FERRAMENTA",
    "Sistema operacional": "SISTEMA_OPERACIONAL", "Sistema operacional / produto": "SISTEMA_OPERACIONAL",
    "Sistema operacional / software livre": "SISTEMA_OPERACIONAL",
    "Plataforma / internet": "PLATAFORMA", "Plataforma / distribuição": "PLATAFORMA",
    "Plataforma / comércio eletrônico": "PLATAFORMA", "Plataforma / portal": "PLATAFORMA",
    "Sistema / governo eletrônico": "SISTEMA", "Governo eletrônico": "SISTEMA", "Governo eletrônico / sistemas": "SISTEMA",
    "Governo eletrônico / plataforma": "SISTEMA", "Sistema / pagamentos": "SISTEMA", "Sistema / finanças": "SISTEMA",
    "Sistema / aplicação": "SISTEMA", "Sistema / ciência e tecnologia": "SISTEMA", "Marco de software": "SISTEMA",
    "Produto / IA": "PRODUTO",
    "Legislação": "LEGISLACAO", "Legislação / segurança": "LEGISLACAO",
    "Movimento / projeto": "INSTITUICAO", "Empresa / mercado de software": "INSTITUICAO", "Empresa / fintech": "INSTITUICAO",
    "Instituição / mercado de software": "INSTITUICAO", "Instituição (contexto)": "INSTITUICAO", "Governança / internet": "INSTITUICAO",
    "Contexto (hardware)": "HARDWARE",
}
EIXO_DA_CATEGORIA = {
    "TEORIA": "fundamentos-e-linguagens", "LINGUAGEM": "fundamentos-e-linguagens", "FERRAMENTA": "fundamentos-e-linguagens",
    "SISTEMA_OPERACIONAL": "sistemas-e-plataformas", "PLATAFORMA": "sistemas-e-plataformas",
    "SISTEMA": "sistemas-e-plataformas", "PRODUTO": "sistemas-e-plataformas",
    "LEGISLACAO": "sociedade-e-mercado", "INSTITUICAO": "sociedade-e-mercado",
    "HARDWARE": "contexto-de-hardware",
}
EIXOS = [
    ("fundamentos-e-linguagens", "Fundamentos e linguagens", "Teoria da computação, linguagens de programação, compiladores e ferramentas de desenvolvimento."),
    ("sistemas-e-plataformas", "Sistemas e plataformas", "Sistemas operacionais, plataformas, sistemas de informação e produtos de software."),
    ("sociedade-e-mercado", "Sociedade e mercado", "Legislação, instituições, empresas e movimentos ligados ao software."),
    ("contexto-de-hardware", "Contexto de hardware", "Máquinas que ajudam a entender o software de cada época (apoio, não é o foco do museu)."),
]

TLDS = {"com", "org", "br", "uk", "gov", "edu", "net", "io", "br/", "int", "info", "mil", "co", "cr", "ch", "de"}
RE_URL = re.compile(r"^[\w.-]+\.([a-z]{2,})(/\S*)?$", re.I)


def sql(texto):
    if texto is None:
        return "NULL"
    return "'" + str(texto).replace("'", "''") + "'"


def num(valor):
    return "NULL" if valor is None else str(int(valor))


def slug(texto, limite=100):
    base = unicodedata.normalize("NFD", texto).encode("ascii", "ignore").decode().lower()
    base = re.sub(r"[^a-z0-9]+", "-", base).strip("-")
    return base[:limite].rstrip("-")


def ler(nome):
    linhas = []
    for linha in (RAIZ / "conteudo" / nome).read_text(encoding="utf-8").splitlines():
        if linha.strip() and not linha.startswith("#"):
            linhas.append([c.strip() for c in linha.split(SEP)])
    return linhas


def sem_apostrofo(texto):
    return texto[1:] if texto.startswith("'") else texto


def parse_data(texto):
    t = sem_apostrofo(texto)
    for padrao, f in [
        (r"^(\d{4})$", lambda m: (int(m[1]), None, None, "ANO")),
        (r"^(\d{4})–\d{4}$", lambda m: (int(m[1]), None, None, "ANO")),
        (r"^Anos (\d{4})$", lambda m: (int(m[1]), None, None, "ANO")),
        (r"^(\d{2})/(\d{4})$", lambda m: (int(m[2]), int(m[1]), None, "MES")),
        (r"^(\d{2})/(\d{2})/(\d{4})$", lambda m: (int(m[3]), int(m[2]), int(m[1]), "DIA")),
        (r"^(\d{2})–\d{2}/(\d{2})/(\d{4})$", lambda m: (int(m[3]), int(m[2]), int(m[1]), "DIA")),
    ]:
        m = re.match(padrao, t)
        if m:
            ano, mes, dia, prec = f(m)
            return t, ano, mes, dia, prec
    raise ValueError("data nao reconhecida: " + texto)


def achar_url(token):
    token = token.strip().rstrip(",")
    m = RE_URL.match(token)
    if m and ("/" in token or m.group(1).lower() in TLDS):
        return token
    return None


def fim_de_citacao(texto):
    """';' tambem separa autores (SILVA; BASTOS); so e separador de fontes apos ')' ou uma URL."""
    t = texto.strip()
    if t.endswith(")"):
        return True
    return any(achar_url(p) and "/" in p for p in t.split())


def separar_nivel_zero(texto):
    partes, atual, prof = [], "", 0
    for c in texto:
        if c == "(":
            prof += 1
        elif c == ")":
            prof -= 1
        if c == ";" and prof == 0 and fim_de_citacao(atual):
            partes.append(atual.strip())
            atual = ""
        else:
            atual += c
    if atual.strip():
        partes.append(atual.strip())
    return partes


def interpretar_fonte(peca):
    """Devolve lista de (titulo, url|None)."""
    m = re.match(r"^(.*?) \((.*)\)(, [^()]*)$", peca)
    if m:  # ex.: "Titulo (url), secao 4.2" -> o complemento passa para o titulo
        peca = f"{m[1]}{m[3]} ({m[2]})"
    i = -1
    if peca.endswith(")"):
        prof = 0
        for k in range(len(peca) - 1, -1, -1):
            if peca[k] == ")":
                prof += 1
            elif peca[k] == "(":
                prof -= 1
                if prof == 0:
                    i = k - 1 if peca[k - 1:k] == " " else -1
                    break
    if i > 0:
        titulo, interno = peca[:i].strip(), peca[i + 2:-1]
        urls = [u for u in (achar_url(p.strip().split(" ")[0]) for p in interno.split(";") if p.strip()) if u]
        if urls:
            return [(titulo, u) for u in urls]
        if achar_url(titulo):
            return [(titulo, titulo + "/" + interno)]
        return [(peca, None)]
    u = achar_url(peca)
    if u:
        return [(u.split("/")[0], u)]
    for palavra in peca.split():
        u = achar_url(palavra)
        if u and "/" in u:
            return [(peca, u)]
    return [(peca, None)]


def https(url):
    return url if url.startswith("http") else "https://" + url


def norm(texto):
    t = unicodedata.normalize("NFD", texto).encode("ascii", "ignore").decode().lower()
    return re.sub(r'["\u201c\u201d]', "", t).strip()


ALIASES = {  # nomes curtos usados nas abas -> titulo completo do evento
    "str": "Sistema de Pagamentos Brasileiro e o STR",
    "criacao do cgi.br": "Criação do Comitê Gestor da Internet no Brasil (CGI.br)",
    "fundacao da sbc": "Fundação da Sociedade Brasileira de Computação (SBC)",
}


def achar_evento(ref, eventos):
    r = norm(ref)
    r = norm(ALIASES.get(r, ref))
    for e in eventos:
        t = norm(e[3])
        if t == r or t.startswith(r + ":") or t.startswith(r + " "):
            return e[0]
    raise ValueError("evento nao encontrado para a referencia: " + ref)


def ano_de(texto):
    m = re.search(r"\d{4}", sem_apostrofo(texto))
    return int(m[0]) if m else None


def nulo_se_verificar(texto):
    return None if texto in ("", "-", "a verificar") else texto


class Fontes:
    def __init__(self):
        self.itens = {}
        self.ordem = []

    def registrar(self, texto):
        ids = []
        for peca in separar_nivel_zero(texto):
            for titulo, url in interpretar_fonte(peca):
                chave = (url or titulo).lower()
                if chave not in self.itens:
                    self.itens[chave] = (len(self.ordem) + 1, titulo, url)
                    self.ordem.append(chave)
                ids.append(self.itens[chave][0])
        return list(dict.fromkeys(ids))


def main():
    if SAIDA.exists() and "--forcar-v3" not in sys.argv:
        # A V3 ja foi aplicada nos bancos (Flyway valida o checksum): ela nao pode mudar.
        # Correcoes e acrescimos da planilha seguem pela migracao repetivel gerada por gerar_acervo.py.
        print("V3 ja aplicada: preservada sem alteracao. Use scripts/gerar_acervo.py para o conteudo novo.")
        return 0
    saida = ["-- GERADO por scripts/gerar_seed.py a partir de conteudo/*.txt. Nao editar a mao.", ""]
    fontes = Fontes()
    saida.append("-- Eixos")
    for s, n, d in EIXOS:
        saida.append(f"INSERT INTO eixo (slug, nome, descricao) VALUES ({sql(s)}, {sql(n)}, {sql(d)});")
    saida += ["", "-- Periodos"]
    for s, n, ai, af, d, o in PERIODOS:
        saida.append(f"INSERT INTO periodo (slug, nome, ano_inicio, ano_fim, descricao, ordem) VALUES "
                     f"({sql(s)}, {sql(n)}, {num(ai)}, {num(af)}, {sql(d)}, {o});")

    eventos, usados = [], set()
    for per, data, titulo, resumo, brasil, tipo, fontes_txt, prio, *_ in ler("eventos.txt"):
        exibicao, ano, mes, dia, prec = parse_data(data)
        cat = CATEGORIA[tipo]
        s = slug(titulo, 90)
        if s in usados:
            s = f"{s}-{ano}"
        assert s not in usados, s
        usados.add(s)
        eventos.append((s, PERIODO_POR_NUMERO[int(per)], EIXO_DA_CATEGORIA[cat], titulo, resumo, exibicao,
                        ano, mes, dia, prec, brasil == "Sim", cat,
                        "NUCLEO" if prio == "Núcleo" else "RESERVA", fontes.registrar(fontes_txt)))

    saida += ["", "-- Eventos"]
    for e in eventos:
        s, per, eixo, titulo, resumo, exib, ano, mes, dia, prec, br, cat, prio, _ = e
        saida.append(
            "INSERT INTO evento (periodo_id, eixo_id, slug, titulo, resumo, data_exibicao, ano, mes, dia, precisao, brasil, categoria, prioridade) "
            f"VALUES ((SELECT id FROM periodo WHERE slug = {sql(per)}), (SELECT id FROM eixo WHERE slug = {sql(eixo)}), "
            f"{sql(s)}, {sql(titulo)}, {sql(resumo)}, {sql(exib)}, {ano}, {num(mes)}, {num(dia)}, {sql(prec)}, "
            f"{'TRUE' if br else 'FALSE'}, {sql(cat)}, {sql(prio)});")

    # ---- personagens e tecnologias
    registros = {"personagem": [], "tecnologia": []}
    saida += ["", "-- Personagens"]
    for slug_, nome, tipo, nasc, fal, pais, papel, evs, fonte in ler("personagens.txt"):
        saida.append(
            "INSERT INTO personagem (slug, nome, tipo, ano_nascimento, ano_falecimento, pais, biografia) VALUES "
            f"({sql(slug_)}, {sql(nome)}, {sql('PESSOA' if tipo == 'Pessoa' else 'ORGANIZACAO')}, "
            f"{num(ano_de(nasc) if nulo_se_verificar(nasc) else None)}, {num(ano_de(fal) if nulo_se_verificar(fal) else None)}, "
            f"{sql(nulo_se_verificar(pais))}, {sql(papel)});")
        registros["personagem"].append((slug_, [achar_evento(r, eventos) for r in evs.split("; ")], fontes.registrar(fonte)))
    saida += ["", "-- Tecnologias"]
    for slug_, nome, cat, ano, desc, _br, evs, fonte in ler("tecnologias.txt"):
        saida.append(
            "INSERT INTO tecnologia (slug, nome, categoria, ano_criacao, descricao) VALUES "
            f"({sql(slug_)}, {sql(nome)}, {sql(cat)}, {num(ano_de(ano))}, {sql(desc)});")
        registros["tecnologia"].append((slug_, [achar_evento(r, eventos) for r in evs.split("; ")], fontes.registrar(fonte)))

    # ---- exposicoes e relacoes
    saida += ["", "-- Exposicoes"]
    exposicoes = []
    for ordem, slug_, titulo, desc, evs in ler("exposicoes.txt"):
        saida.append(f"INSERT INTO exposicao (slug, titulo, descricao, ordem) VALUES ({sql(slug_)}, {sql(titulo)}, {sql(desc)}, {int(ordem)});")
        exposicoes.append((slug_, [achar_evento(r, eventos) for r in evs.split("; ")]))
    relacoes = [(achar_evento(a, eventos), tipo, achar_evento(b, eventos)) for a, tipo, b, _ in ler("relacoes.txt")]

    # ---- fontes (agora com todas as fontes registradas) e ligacoes
    saida += ["", "-- Fontes"]
    for chave in fontes.ordem:
        _, titulo, url = fontes.itens[chave]
        saida.append(f"INSERT INTO fonte (titulo, url, acessado_em) VALUES ({sql(titulo[:500])}, "
                     f"{sql(https(url)[:1000]) if url else 'NULL'}, DATE '{ACESSO}');")

    def fonte_sub(fid):
        _, titulo, url = fontes.itens[fontes.ordem[fid - 1]]
        cond = f"url = {sql(https(url)[:1000])}" if url else "url IS NULL"
        return f"(SELECT id FROM fonte WHERE titulo = {sql(titulo[:500])} AND {cond})"

    saida += ["", "-- Ligacoes"]
    for e in eventos:
        for fid in e[-1]:
            saida.append(f"INSERT INTO evento_fonte (evento_id, fonte_id) VALUES "
                         f"((SELECT id FROM evento WHERE slug = {sql(e[0])}), {fonte_sub(fid)});")
    for slug_, evs, fids in registros["personagem"]:
        for ev in dict.fromkeys(evs):
            saida.append(f"INSERT INTO evento_personagem (evento_id, personagem_id) VALUES "
                         f"((SELECT id FROM evento WHERE slug = {sql(ev)}), (SELECT id FROM personagem WHERE slug = {sql(slug_)}));")
        for fid in fids:
            saida.append(f"INSERT INTO personagem_fonte (personagem_id, fonte_id) VALUES "
                         f"((SELECT id FROM personagem WHERE slug = {sql(slug_)}), {fonte_sub(fid)});")
    for slug_, evs, fids in registros["tecnologia"]:
        for ev in dict.fromkeys(evs):
            saida.append(f"INSERT INTO evento_tecnologia (evento_id, tecnologia_id) VALUES "
                         f"((SELECT id FROM evento WHERE slug = {sql(ev)}), (SELECT id FROM tecnologia WHERE slug = {sql(slug_)}));")
        for fid in fids:
            saida.append(f"INSERT INTO tecnologia_fonte (tecnologia_id, fonte_id) VALUES "
                         f"((SELECT id FROM tecnologia WHERE slug = {sql(slug_)}), {fonte_sub(fid)});")
    for slug_, evs in exposicoes:
        for pos, ev in enumerate(evs):  # ordem a partir de 0 (@OrderColumn)
            saida.append(f"INSERT INTO exposicao_evento (exposicao_id, evento_id, ordem) VALUES "
                         f"((SELECT id FROM exposicao WHERE slug = {sql(slug_)}), (SELECT id FROM evento WHERE slug = {sql(ev)}), {pos});")
    for a, tipo, b in relacoes:  # nos dois sentidos, para navegar a partir de qualquer evento
        for x, y in ((a, b), (b, a)):
            saida.append(f"INSERT INTO evento_relacao (evento_id, relacionado_id, tipo_relacao) VALUES "
                         f"((SELECT id FROM evento WHERE slug = {sql(x)}), (SELECT id FROM evento WHERE slug = {sql(y)}), {sql(tipo)});")
    SAIDA.write_text("\n".join(saida) + "\n", encoding="utf-8", newline="\n")
    print(f"{len(eventos)} eventos, {len(registros['personagem'])} personagens, {len(registros['tecnologia'])} tecnologias, {len(exposicoes)} exposicoes, {len(relacoes)} relacoes, {len(fontes.ordem)} fontes -> {SAIDA.relative_to(RAIZ)}")


if __name__ == "__main__":
    sys.exit(main())
