"""Compara a API rodando em PostgreSQL com a API rodando em H2, rota por rota.

Uso (as duas APIs ja no ar, com bancos novos e vazios de interacoes):
    python scripts/comparar-h2-postgres.py http://localhost:18080 http://localhost:18081

O primeiro endereco deve ser a API em PostgreSQL; o segundo, a API em H2.
Leitura: compara o JSON de todas as listas e de todos os verbetes.
Escrita: cria uma sessao e registra interacoes nas duas, e compara as respostas e os erros.
Termina com codigo 1 se houver qualquer diferenca.
"""
import json
import sys
import urllib.error
import urllib.parse
import urllib.request

PG, H2 = sys.argv[1].rstrip("/"), sys.argv[2].rstrip("/")
diferencas = []
contagem = {"get": 0, "post": 0}


def pedir(base, caminho, corpo=None):
    dados = None if corpo is None else (corpo if isinstance(corpo, bytes) else json.dumps(corpo).encode())
    req = urllib.request.Request(base + caminho, data=dados, method="POST" if dados is not None else "GET",
                                 headers={"Content-Type": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=30) as r:
            return r.status, json.loads(r.read() or b"null")
    except urllib.error.HTTPError as e:
        texto = e.read()
        try:
            return e.code, json.loads(texto)
        except ValueError:
            return e.code, texto.decode(errors="replace")


def comparar_get(caminho):
    contagem["get"] += 1
    a, b = pedir(PG, caminho), pedir(H2, caminho)
    if a != b:
        diferencas.append(f"GET {caminho}: PostgreSQL={str(a)[:200]} | H2={str(b)[:200]}")
    return a[1]


def sem_variaveis(resposta):
    """Tira o que muda de uma execucao para outra (id gerado, horario, caminho da instancia)."""
    if isinstance(resposta, dict):
        return {k: sem_variaveis(v) for k, v in resposta.items()
                if k not in ("id", "sessaoId", "iniciadaEm", "ocorridoEm", "instance", "timestamp")}
    return resposta


def comparar_post(caminho, corpo_pg, corpo_h2=None, esperado=None):
    contagem["post"] += 1
    a = pedir(PG, caminho, corpo_pg)
    b = pedir(H2, caminho, corpo_pg if corpo_h2 is None else corpo_h2)
    if a[0] != b[0] or sem_variaveis(a[1]) != sem_variaveis(b[1]):
        diferencas.append(f"POST {caminho}: PostgreSQL={a} | H2={b}")
    if esperado is not None and a[0] != esperado:
        diferencas.append(f"POST {caminho}: esperado {esperado}, PostgreSQL respondeu {a[0]}")
    return a, b


# --- leitura ---
for rota in ["/api/eixos", "/api/periodos", "/api/eventos", "/api/personagens", "/api/tecnologias",
             "/api/exposicoes", "/api/fontes", "/api/eventos?brasil=true", "/api/eventos?brasil=false"]:
    comparar_get(rota)
for eixo in comparar_get("/api/eixos"):
    comparar_get("/api/eventos?eixo=" + eixo["slug"])
for periodo in comparar_get("/api/periodos"):
    comparar_get(f"/api/periodos/{periodo['slug']}/eventos")
for colecao in ["eventos", "personagens", "tecnologias", "exposicoes"]:
    for item in comparar_get("/api/" + colecao):
        comparar_get(f"/api/{colecao}/{item['slug']}")
for termo in ["linux", "cobol", "plankalkul", "computação", "BRASIL", "pix", "ia"]:
    q = urllib.parse.quote(termo)
    comparar_get(f"/api/busca?q={q}")
    comparar_get(f"/api/busca?q={q}&ordem=cronologica")
for rota in ["/api/busca?q=a", "/api/busca", "/api/eventos/nao-existe", "/api/periodos/nao-existe/eventos"]:
    comparar_get(rota)

# --- escrita ---
(st_pg, s_pg), (st_h2, s_h2) = comparar_post("/api/sessoes", {"dispositivo": "comparacao"}, esperado=201)
for tipo, tela, alvo_tipo, alvo_id in [("ABRIR_TELA", "inicio", None, None),
                                       ("ABRIR_PERIODO", "periodo", "PERIODO", "fundamentos"),
                                       ("ABRIR_EVENTO", "evento", "EVENTO", "urna-eletronica-brasileira"),
                                       ("FILTRAR_EIXO", "linha-do-tempo", "EIXO", "sistemas"),
                                       ("BUSCAR", "busca", "BUSCA", "cobol")]:
    corpo = {"tipoEvento": tipo, "tela": tela, "alvoTipo": alvo_tipo, "alvoId": alvo_id}
    comparar_post("/api/interacoes", dict(corpo, sessaoId=s_pg["id"]), dict(corpo, sessaoId=s_h2["id"]), esperado=201)
comparar_post("/api/interacoes", {"sessaoId": "nao-existe", "tipoEvento": "ABRIR_TELA", "tela": "x"}, esperado=404)
comparar_post("/api/interacoes", {"sessaoId": s_pg["id"], "tela": "x"},
              {"sessaoId": s_h2["id"], "tela": "x"}, esperado=400)
comparar_post("/api/interacoes", {"sessaoId": "x", "tipoEvento": "INEXISTENTE", "tela": "x"}, esperado=400)
comparar_post("/api/interacoes", {"sessaoId": "x", "tipoEvento": "ABRIR_TELA", "tela": "t" * 61}, esperado=400)
comparar_post("/api/interacoes", b"{nao e json", esperado=400)
estat = comparar_get("/api/estatisticas")

print(f"Rotas GET comparadas: {contagem['get']}; requisicoes POST comparadas: {contagem['post']}")
print("Estatisticas depois das interacoes:", json.dumps(estat, ensure_ascii=False)[:300])
if diferencas:
    print(f"{len(diferencas)} diferenca(s):")
    for d in diferencas[:30]:
        print(" -", d)
    sys.exit(1)
print("Nenhuma diferenca entre PostgreSQL e H2.")
