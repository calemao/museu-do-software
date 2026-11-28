#!/usr/bin/env python3
"""
Gera docs/licencas-imagens.md: condições de uso das imagens registradas em conteudo/midias.txt.

Não confere as páginas de origem (isso foi feito à mão e está registrado na coluna de observação da planilha).
Classifica a licença declarada, indica o que cada uma exige numa publicação e sinaliza o que precisa de
atenção. Não altera nenhuma licença.

Uso: python scripts/auditar_licencas.py
"""
import re
from collections import Counter
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
ORIGEM = RAIZ / "conteudo" / "midias.txt"
DESTINO = RAIZ / "docs" / "licencas-imagens.md"

CAMPOS = ["verbete", "ordem", "titulo", "url", "pagina", "autor", "licenca", "credito", "legenda", "alt",
          "provisoria", "observacao"]


def familia(lic: str) -> str:
    l = lic.lower()
    if "domínio público" in l or "cc0" in l:
        return "Domínio público / CC0"
    if "cc by-sa" in l or "gfdl" in l:
        return "CC BY-SA ou GFDL (atribuição + mesma licença)"
    if "cc by" in l:
        return "CC BY (atribuição)"
    if "mit" in l or "apache" in l:
        return "Licença de software (MIT / Apache 2.0)"
    return "Permissão específica"


def condicoes(lic: str) -> tuple[str, str]:
    """(atribuição exigida, outras condições)"""
    l = lic.lower()
    if "domínio público" in l or l.startswith("cc0"):
        return "Não exigida (recomendada)", "—"
    outras = []
    if "by-sa" in l:
        outras.append("obra derivada sob a mesma licença")
    if "gfdl" in l and "cc by-sa" not in l:
        outras.append("GFDL: acompanhar o texto da licença")
    if "mit" in l or "apache" in l:
        outras.append("manter o aviso de copyright e a licença")
    if "jornal da usp" in l:
        outras.append("citar o Jornal da USP e o autor")
    return "Sim", "; ".join(outras) or "—"


def alertas(r: dict) -> list[str]:
    a = []
    l = r["licenca"].lower()
    if re.search(r"\bmarca (registrada|da)\b", l) or "logotipo" in r["titulo"].lower():
        a.append("marca registrada: usar só para identificar a empresa")
    if "segundo o wikimedia commons" in l:
        a.append("domínio público pela marcação do Commons; confirmar a origem antes de uso comercial")
    if "sem autorização registrada" in l:
        a.append("marcação CC0 do Commons não usada; uso apoiado na política do Jornal da USP")
    if "permissão de" in l:
        a.append("permissão pessoal do autor; manter a atribuição")
    if not r["credito"].strip():
        a.append("SEM CRÉDITO EXIBIDO")
    if not r["pagina"].strip():
        a.append("SEM PÁGINA DE ORIGEM")
    if not r["alt"].strip():
        a.append("SEM TEXTO ALTERNATIVO")
    if r["provisoria"].strip().lower() == "sim":
        a.append("PROVISÓRIA: não publicar")
    if not re.search(r"(conferid|revalidad|confirmad)[ao]s?.*\d{2}/\d{2}/\d{4}|\d{2}/\d{2}/\d{4}.*(conferid|revalidad|confirmad)",
                     r["observacao"], re.I):
        a.append("sem data de conferência registrada")
    return a


def main():
    linhas = [l.rstrip("\n") for l in ORIGEM.read_text(encoding="utf-8").splitlines()
              if l.strip() and not l.startswith("#")]
    regs = [dict(zip(CAMPOS, (c.strip() for c in l.split(" || ")))) for l in linhas]
    fam = Counter(familia(r["licenca"]) for r in regs)
    hosts = Counter(re.sub(r"https?://([^/]+)/.*", r"\1", r["url"]) for r in regs)
    com_alerta = [r for r in regs if alertas(r)]
    graves = [r for r in regs if any(x.isupper() or x.startswith("SEM") or x.startswith("PROV")
                                     for x in alertas(r))]

    out = ["# Licenças das imagens", "",
           "Arquivo gerado por `scripts/auditar_licencas.py` a partir de `conteudo/midias.txt`. Não edite à mão.", "",
           "Este documento resume **o que cada licença exige** numa publicação. A conferência de cada licença na página "
           "de origem foi feita à mão e está registrada na planilha (coluna de observação) e no inventário de "
           "[auditoria-verbetes.md](auditoria-verbetes.md). Ter uma licença registrada não autoriza qualquer uso: "
           "as condições abaixo valem para qualquer publicação.", "",
           "## Resumo", "",
           f"- **{len(regs)} imagens**, nenhuma provisória." if not any(r['provisoria'].lower() == 'sim' for r in regs)
           else f"- **{len(regs)} imagens**.",
           f"- Imagens sem crédito, sem página de origem, sem texto alternativo ou provisórias: **{len(graves)}**.",
           f"- Imagens com algum ponto de atenção (marca, marcação de domínio público feita por terceiros, permissão específica, sem data de conferência): **{len(com_alerta)}**.",
           "", "| Família de licença | Imagens | O que exige |", "| --- | ---: | --- |"]
    exige = {
        "Domínio público / CC0": "Nada; recomenda-se manter o crédito",
        "CC BY-SA ou GFDL (atribuição + mesma licença)": "Crédito ao autor, indicação da licença e link; obra derivada (recorte, montagem) sob a mesma licença",
        "CC BY (atribuição)": "Crédito ao autor, indicação da licença e link",
        "Licença de software (MIT / Apache 2.0)": "Manter o aviso de copyright e a indicação da licença",
        "Permissão específica": "Seguir a permissão registrada (ver tabela)",
    }
    for k, v in fam.most_common():
        out.append(f"| {k} | {v} | {exige[k]} |")
    out += ["", "Hospedagem das imagens (todas externas ao projeto):", ""]
    out += [f"- `{h}`: {n}" for h, n in hosts.most_common()]
    out += ["", "## Como o museu cumpre as condições", "",
            "- Cada imagem é exibida com o crédito, a licença e um link para a página de origem (componente `Figura`).",
            "- As imagens são carregadas do endereço original, sem cópia nem recorte; por isso nenhuma obra derivada é distribuída.",
            "- Logotipos aparecem só para identificar a empresa ou o produto do verbete.", "",
            "## Antes de copiar as imagens para dentro do projeto", "",
            "Copiar as imagens para o repositório (para não depender da internet na apresentação) é permitido por todas as "
            "licenças registradas, desde que o crédito, a licença e o link de origem continuem visíveis. Cuidados:", "",
            "- Imagens CC BY-SA ou GFDL redimensionadas ou recortadas viram obra derivada e precisam continuar sob a mesma licença.",
            "- Imagens GFDL exigem que o texto da licença acompanhe a distribuição; prefira a opção CC BY-SA quando o arquivo tiver licença dupla.",
            "- Para a imagem do Patinho Feio, vale a política do Jornal da USP (citar o jornal e o autor).",
            "", "## Pontos de atenção", "",
            "| Verbete | Imagem | Licença registrada | Atenção |", "| --- | --- | --- | --- |"]
    for r in com_alerta:
        out.append(f"| {r['verbete']} | {r['titulo']} | {r['licenca']} | {'; '.join(alertas(r))} |")
    out += ["", "## Todas as imagens", "",
            "| Verbete | Nº | Imagem | Autor ou instituição | Licença | Atribuição | Outras condições |",
            "| --- | ---: | --- | --- | --- | --- | --- |"]
    for r in regs:
        atr, outras = condicoes(r["licenca"])
        out.append(f"| {r['verbete']} | {r['ordem']} | [{r['titulo']}]({r['pagina']}) | {r['autor']} | {r['licenca']} | {atr} | {outras} |")
    DESTINO.write_text("\n".join(out) + "\n", encoding="utf-8", newline="\n")
    print(f"{len(regs)} imagens; {len(graves)} com falta grave; {len(com_alerta)} com ponto de atenção -> {DESTINO.relative_to(RAIZ)}")


if __name__ == "__main__":
    main()
