# Museu do Software

Projeto Integrador 2026/2 (SENAI FATESG, Engenharia de Software, 6º período). Museu web responsivo sobre a história do software, em cinco períodos, com destaques brasileiros em cada um.

## Períodos

1. Primórdios (antes de 1950)
2. Fundação (1950–1970)
3. Expansão (1970–1990)
4. Internet (1990–2010)
5. Era Digital e IA (2010–hoje)

## Situação

Fase de pesquisa e definição de escopo. Ainda não há código.

## Estrutura

- `docs/`: escopo, arquitetura, decisões e relatório.
- `conteudo/`: dados históricos validados (planilha de pesquisa exportada) e suas fontes.

## Prazos

- Ponto de controle: 03/12/2026
- Entrega: 05/12/2026, 23h59
- Apresentação: 07/12/2026

## Regras de conteúdo

- Apenas história do software; hardware entra só como contexto.
- Cada item tem ao menos uma fonte consultável; divergências entre fontes ficam registradas.
- Referências em ABNT.

## Textos ampliados e imagens dos verbetes

- `conteudo/textos/<slug>.md`: texto ampliado do verbete (seções `@@ fontes` e `@@ texto`). No texto: `## Seção`, `> **Rótulo.** destaque`, `:: data | marco`, `[[imagem N]]`, `[[comparar N M]]`.
- `conteudo/midias.txt`: aba "Mídias" da planilha (imagem, legenda, texto alternativo, crédito, licença, página de origem e se é **provisória**).
- `python3 scripts/gerar_textos.py` gera `R__textos_e_midias.sql`, migração repetível: o Flyway a reaplica quando muda, sem apagar `api\data`.

Imagens com `provisoria = Sim` são materiais protegidos usados apenas no ambiente acadêmico. Antes de qualquer publicação, troque-as: `SELECT url, fonte_url FROM midia WHERE provisoria = TRUE`.
