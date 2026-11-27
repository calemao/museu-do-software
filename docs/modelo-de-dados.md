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
| midia | id, tipo, url, legenda, alt, entidade vinculada |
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

## Endpoints previstos
- GET: `/api/eixos`, `/api/periodos`, `/api/periodos/{slug}/eventos`, `/api/eventos/{slug}`, `/api/eventos?brasil=true`, `/api/personagens`, `/api/personagens/{slug}`, `/api/tecnologias`, `/api/tecnologias/{slug}`, `/api/exposicoes`, `/api/exposicoes/{slug}`, `/api/busca?q=`, `/api/fontes`, `/api/estatisticas`.
- POST: `/api/sessoes`, `/api/interacoes`.

Os nomes exatos de colunas e restrições serão fechados nas migrações do Flyway.

## Carga de conteúdo
- `conteudo/*.txt`: exportação das abas Eventos, Personagens, Tecnologias, Exposições e Relações (separador ` || `).
- `python scripts/gerar_seed.py` gera `api/src/main/resources/db/migration/V3__conteudo_inicial.sql`. Não editar o V3 à mão: alterar a planilha, atualizar o `.txt` e gerar de novo.
- Fontes: o gerador separa as referências do campo "Fonte (consultável)"; referências sem URL ficam só com o título.
- Relações entre eventos são gravadas nos dois sentidos para navegação.
- Datas "a verificar" de nascimento e falecimento entram como nulas.
