# Museu do Software

Projeto Integrador 2026/2 (SENAI FATESG, Engenharia de Software, 6º período). Museu web responsivo sobre a história do software, em cinco períodos, com destaques brasileiros em cada um.

## Períodos

1. Primórdios (antes de 1950)
2. Fundação (1950–1970)
3. Expansão (1970–1990)
4. Internet (1990–2010)
5. Era Digital e IA (2010–hoje)

## Situação

API (Java 21, Spring Boot 3.4, Flyway, H2) e front-end (Angular) funcionando, com 71 eventos em ordem cronológica, todos com texto ampliado, fontes e imagem ou ilustração interativa. Auditoria em `docs/auditoria-verbetes.md` (gerada por `scripts/gerar_auditoria.py`).

## Estrutura

- `api/`: API REST (porta 8080). Banco H2 em arquivo em `api/data` (não apague: o Flyway atualiza o conteúdo sozinho).
- `app/`: front-end Angular (porta 4200, com proxy de `/api` para a 8080).
- `conteudo/`: dados históricos validados (planilha de pesquisa exportada), textos ampliados e imagens.
- `scripts/`: geração das migrações a partir da planilha e verificações.
- `docs/`: escopo, arquitetura, decisões e relatório.

## Como executar (Windows, PowerShell)

```powershell
# testes da API (instala o Maven em C:\Dev\tools se faltar)
powershell -ExecutionPolicy Bypass -File .\scripts\verificar.ps1

# API em http://localhost:8080 (documentação em /swagger-ui.html; interface original em /swagger-claro)
cd api; mvn spring-boot:run

# em outro terminal: front-end em http://localhost:4200
cd app; npm install; npm start

# em um terceiro terminal, com os dois rodando: confere a integração
powershell -ExecutionPolicy Bypass -File .\scripts\verificar-integracao.ps1

# com a API parada: consulta o banco (somente leitura)
powershell -ExecutionPolicy Bypass -File .\scripts\verificar-integracao.ps1 -Banco
```

Testes do front-end: `cd app; npm test -- --watch=false`.

Auditoria de todas as páginas com Playwright (API e Angular rodando; Python 3 instalado):

```powershell
pip install playwright
python -m playwright install chromium
python scripts\auditoria-paginas.py http://localhost:4200
python scripts\gerar_auditoria.py auditoria-paginas.json
```

## Ordem cronológica

Todas as listas da API seguem `Cronologia.ORDEM`: período (Primórdios a Era Digital e IA) e depois ano, mês e dia comparados como números, nunca como texto. Intervalos são ordenados pelo início e exibidos como estão ("1942–1945"); datas aproximadas aparecem com "cerca de"; quando o mês ou o dia não estão confirmados, o evento fica antes dos eventos do mesmo ano com data completa. Cada evento traz `chaveCronologica`, usada pelo front para ordenar listas combinadas. A busca aceita `ordem=cronologica` (o padrão é a relevância). Os campos `ano_fim`, `data_aproximada` e `nota_data` vêm das colunas K a M da aba Eventos.

## Prazos

- Ponto de controle: 03/12/2026
- Entrega: 05/12/2026, 23h59
- Apresentação: 07/12/2026

## Regras de conteúdo

- Apenas história do software; hardware entra só como contexto.
- Cada item tem ao menos uma fonte consultável; divergências entre fontes ficam registradas.
- Referências em ABNT.

## Textos ampliados e imagens dos verbetes

- `conteudo/textos/<slug>.md`: texto ampliado do verbete (seções `@@ fontes` e `@@ texto`). No texto: `## Seção`, `- lista`, `> **Rótulo.** destaque`, `:: data | marco`, `[[imagem N]]`, `[[comparar N M]]`, `[[interativo nome]]`, blocos de código com três crases e links internos `[texto](/evento/slug)`.
- Interativos: componentes próprios registrados no `@switch` de `app/src/app/shared/texto-rico.ts` e ilustrações configuráveis em `app/src/app/shared/diagramas.ts`. O gerador lê os dois arquivos e recusa nomes desconhecidos e verbetes sem imagem nem recurso visual.
- Fluxo das imagens: aba "Mídias" da planilha → baixar como CSV → `python3 scripts/midias_csv_para_txt.py Midias.csv` (gera `conteudo/midias.txt`) → `python3 scripts/gerar_textos.py`. Não edite `midias.txt` à mão: a alteração parte da planilha.
- `python3 scripts/gerar_textos.py` valida verbetes, imagens, links internos, interativos e tamanhos de coluna e gera `R__textos_e_midias.sql`, migração repetível: o Flyway a reaplica quando muda, sem apagar `api\data`.

Imagens com `provisoria = Sim` são materiais protegidos usados apenas no ambiente acadêmico. Antes de qualquer publicação, troque-as: `SELECT url, fonte_url FROM midia WHERE provisoria = TRUE`.
