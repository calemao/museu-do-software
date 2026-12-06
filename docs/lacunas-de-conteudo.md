# Lacunas de conteúdo e pendências

Análise da planilha (71 eventos desde 28/11/2026). Todos os verbetes têm texto ampliado; veja `docs/auditoria-verbetes.md`. As lacunas abaixo são recomendações para decidir junto com a orientação.

## Como acrescentar um evento novo

A V3 (conteúdo inicial) já foi aplicada e está congelada. Desde 28/11/2026, eventos novos entram por linha nova na aba Eventos da planilha, com o slug na coluna J; `scripts/gerar-migracoes.mjs` gera a migração repetível `R__acervo_e_cronologia.sql`, que insere ou atualiza os registros sem tocar na V3. Foi assim que entraram Protheus, ADVPL e TL++.

## Lacunas encontradas

| Período | Lacuna | Por que importa | Prioridade sugerida |
|---|---|---|---|
| Expansão (1970–1990) | Interfaces gráficas (Xerox Alto, Apple Macintosh, Microsoft Windows) | Nenhum evento trata da interface gráfica, que mudou o uso do software por pessoas comuns. | Alta |
| Internet (1990–2010) | Smartphones e sistemas móveis (Android) | A App Store está na planilha, mas o Android só aparece citado no verbete do Linux. | Média |
| Internet (1990–2010) | Controle de versão distribuído (Git) | Ferramenta central da engenharia de software atual; conversa com Linux e software livre. | Média |
| Fundação (1950–1970) | Primeiro sistema operacional ou sistemas de tempo compartilhado | O Unix aparece, mas não o que veio antes dele (Multics, por exemplo). | Baixa |

Cada evento novo precisa seguir as regras do projeto: datas e fatos conferidos em ao menos uma fonte consultável, registrados na planilha antes de virar migração.

## Pendências das imagens

Situação em 28/11/2026 (revisão da tarde): 84 imagens em 68 verbetes, nenhuma provisória; as 84 licenças foram conferidas nas páginas de origem nesse dia (Wikimedia Commons, Jornal da USP, YouTube, GitHub da TOTVS e da Maritaca AI e Flickr do MCTI). A coluna "Fotografia histórica" da auditoria separa fotografias, documentos, ilustrações de terceiros e provisórias, e o inventário no fim de `docs/auditoria-verbetes.md` lista cada imagem com a sua confirmação.

- **Endereços das imagens**: o Wikimedia Commons deixou de servir de forma confiável miniaturas pedidas por `Special:FilePath?width=N` quando a largura não é uma das padronizadas ou é maior que o original (a auditoria com Playwright acusou 8 imagens que não carregavam). Todas as imagens do Commons passaram a apontar para o arquivo original (até 1280 px) ou para a miniatura padrão de 1280 px, conferidas uma a uma no navegador.
- **Licenças conferidas no Commons em 28/11/2026**: as 3 fotos de IBM 1130 e a do console, o campus da UFRJ, a fila da App Store, Linus Torvalds, as duas capturas do portal do governo e o retrato de Ernesto Haberkorn deixaram de ser provisórias, com autor e licença registrados na aba Mídias.
- **Urna eletrônica**: as fotos do site do TSE não carregam fora do próprio site (bloqueio de uso externo). Foram trocadas pela foto da UE2020 publicada pelo TSE no Wikimedia Commons (domínio público) e pela linha do tempo da Justiça Eleitoral (CC BY-SA 4.0). Não há foto da UE96 com licença verificável.
- **Provisórias regularizadas ou substituídas (3 de 3)**: o logotipo do UOL teve a licença confirmada (CC BY-SA 3.0, com autorização da empresa registrada no Commons, ticket VRT 2014100910016743); a foto do Patinho Feio do gov.br, sem crédito, foi trocada pela da Comunicação Poli/USP publicada no Jornal da USP, cuja política permite reproduzir fotos com crédito; a captura protegida da nova interface do Protheus saiu da exibição e deu lugar ao logotipo da TOTVS cedido pela empresa ao Commons (ticket VRT 2014040810022241). Não foi encontrada captura de tela do Protheus com licença verificável.
- **Foto de Laércio Cosentino**: licença CC BY 3.0 revalidada no próprio YouTube (vídeo do canal CDTV de 23/08/2018, ABES Conference de 20/08/2018).
- **Verbetes que ganharam imagem (9 de 12)**: ADVPL e TL++ (capturas e logotipo do GitHub oficial da TOTVS, Apache 2.0 e MIT), Marco Civil (Câmara dos Deputados e Arena NETmundial), Booknet (logotipo do Submarino), MariTalk e Sabiá (interface web do MariTalk de 2023, do GitHub da Maritaca AI, MIT; o gráfico do relatório Sabiá-2, CC BY 4.0, foi descartado porque o arXiv bloqueia o uso externo das imagens), Amazônia IA (Flickr do MCTI), FUSP (dois IBM 1620), SOX (recriação do logotipo, identificada como tal) e ABES (arquivo institucional cedido ao Commons).
- **Ainda sem imagem (3)**: ICP-Brasil, Cadê e SOD. Os motivos estão em `docs/auditoria-verbetes.md`. Candidatas: reprodução do Diário Oficial de 29/06/2001 (ato oficial, fora da proteção autoral), acervo da Cobra/BB para o Cobra 530, pedido de autorização ao UOL/Yahoo para o logotipo do Cadê.

Para listar as provisórias (hoje nenhuma): `SELECT url, fonte_url FROM midia WHERE provisoria = TRUE`.

## Datas revistas nesta rodada

- **Amazônia IA**: a planilha dizia 04/2025. As reportagens de 2024 (Startupi, Mobile Time e Canaltech) mostram o anúncio em 30/07/2024, na 5ª CNCTI, e o chat aberto ao público no início de agosto de 2024; em abril de 2025 houve uma apresentação com a Ascenty. A data passou a 08/2024, com nota.
- **SIGA**: o relato do próprio Ernesto Haberkorn (blog da ERPFlex) data a abertura do *bureau* em 19/09/1974, logo depois de a Siemens fechar a ESC; Terra, Diário do Comércio e um artigo acadêmico também dão 1974. O ano de 1969 aparece na Wikipédia, em textos de divulgação e numa reportagem do Startupi de 2013, sempre na voz de quem escreve. O texto da Microsiga registra a divergência e adota 1974. Falta o registro de abertura da empresa para encerrar a questão.

## Números que envelhecem

Os verbetes do Pix, do ChatGPT e do Nubank trazem estatísticas datadas (2024 a 2026). Revise antes da apresentação se houver números novos do Banco Central ou da OpenAI.
