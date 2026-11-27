#!/usr/bin/env python3
"""Gera a migracao Flyway V3 (conteudo inicial) a partir dos arquivos de conteudo/.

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
    for per, data, titulo, resumo, brasil, tipo, fontes_txt, prio in ler("eventos.txt"):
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

    saida += ["", "-- Fontes"]
    for chave in fontes.ordem:
        _, titulo, url = fontes.itens[chave]
        saida.append(f"INSERT INTO fonte (titulo, url, acessado_em) VALUES ({sql(titulo[:500])}, "
                     f"{sql(https(url)[:1000]) if url else 'NULL'}, DATE '{ACESSO}');")
    saida += ["", "-- Evento x Fonte (o id da fonte segue a ordem de insercao acima)"]
    for e in eventos:
        for fid in e[-1]:
            saida.append(f"INSERT INTO evento_fonte (evento_id, fonte_id) VALUES "
                         f"((SELECT id FROM evento WHERE slug = {sql(e[0])}), "
                         f"(SELECT id FROM fonte WHERE titulo = {sql(fontes.itens[fontes.ordem[fid - 1]][1][:500])} "
                         f"AND {'url = ' + sql(https(fontes.itens[fontes.ordem[fid - 1]][2])[:1000]) if fontes.itens[fontes.ordem[fid - 1]][2] else 'url IS NULL'}));")
    SAIDA.write_text("\n".join(saida) + "\n", encoding="utf-8")
    print(f"{len(eventos)} eventos, {len(fontes.ordem)} fontes -> {SAIDA.relative_to(RAIZ)}")


if __name__ == "__main__":
    sys.exit(main())
