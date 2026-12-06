# Modelo de dados

17 tabelas de domínio, mais a tabela de controle do Flyway (`flyway_schema_history`).

## Tabelas de conteúdo (8)
| Tabela | Campos principais |
| --- | --- |
| eixo | id, slug, nome, descricao |
| periodo | id, slug, nome, ano_inicio, ano_fim, descricao, ordem |
| evento | id, periodo_id, eixo_id, slug, titulo, resumo, texto, data_exibicao (texto), ano, mes, dia (opcionais), precisao (DIA, MES ou ANO), brasil, categoria (lista fechada), prioridade (NUCLEO ou RESERVA), observacao |
| personagem | id, slug, nome, tipo (PESSOA ou ORGANIZACAO), ano_nascimento, ano_falecimento, pais, biografia |
| tecnologia | id, slug, nome, categoria, ano_criacao, descricao |
| fonte | id, titulo, autores, tipo, ano_publicacao, url, acessado_em |
| midia | id, tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id, personagem_id ou tecnologia_id |
| exposicao | id, slug, titulo, descricao, ordem |

## Tabelas de ligação (7)
evento_relacao, evento_personagem, evento_tecnologia, evento_fonte, personagem_fonte, tecnologia_fonte, exposicao_evento.

## Tabelas de analytics (2)
| Tabela | Campos principais |
| --- | --- |
| sessao | id, iniciada_em, dispositivo |
| interacao | id, sessao_id, tipo_evento, tela, alvo_tipo, alvo_id (sem FK), ocorrido_em |

- `tipo_evento`: ABRIR_TELA, ABRIR_PERIODO, ABRIR_EVENTO, ABRIR_PERSONAGEM, ABRIR_TECNOLOGIA, ABRIR_EXPOSICAO, ABRIR_FONTE, FILTRAR_EIXO, FILTRAR_BRASIL, BUSCAR.
- `alvo_tipo`: PERIODO, EIXO, EVENTO, PERSONAGEM, TECNOLOGIA, EXPOSICAO, BUSCA.

## Endpoints
Todos implementados. A tabela completa, com parâmetros e respostas, está em [arquitetura.md](arquitetura.md), seção 8, e na documentação OpenAPI (`/swagger-ui.html`).

## Migrações
- `V1__modelo_inicial.sql` a `V5__cronologia.sql`: estrutura, restrições e carga inicial. Não são editadas depois de aplicadas.
- `R__acervo_e_cronologia.sql` e `R__textos_e_midias.sql`: migrações repetíveis geradas pelos scripts; o Flyway as reaplica quando o conteúdo muda, sem apagar `api/data`.
- Diagrama entidade-relacionamento em [arquitetura.md](arquitetura.md), seção 7.

## Carga de conteúdo
- `conteudo/*.txt`: exportação das abas Eventos, Personagens, Tecnologias, Exposições e Relações (separador ` || `).
- A V3 (`V3__conteudo_inicial.sql`) foi gerada a partir desses arquivos em 27/11/2026 e está congelada (o Flyway confere o checksum). Correções e acréscimos da planilha entram pelas migrações repetíveis geradas por `node scripts/gerar-migracoes.mjs`. Não editar à mão nenhuma das migrações.
- Fontes: o gerador separa as referências do campo "Fonte (consultável)"; referências sem URL ficam só com o título.
- Relações entre eventos são gravadas nos dois sentidos para navegação.
- Datas "a verificar" de nascimento e falecimento entram como nulas.
