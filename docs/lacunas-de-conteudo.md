# Lacunas de conteúdo e pendências

Análise da planilha (71 eventos desde 28/11/2026). Todos os verbetes têm texto ampliado; veja `docs/auditoria-verbetes.md`. As lacunas abaixo são recomendações para decidir junto com a orientação.

## Como acrescentar um evento novo

A V3 (conteúdo inicial) já foi aplicada e está congelada. Desde 28/11/2026, eventos novos entram por linha nova na aba Eventos da planilha, com o slug na coluna J; `scripts/gerar_acervo.py` gera a migração repetível `R__acervo_e_cronologia.sql`, que insere ou atualiza os registros sem tocar na V3. Foi assim que entraram Protheus, ADVPL e TL++.

## Lacunas encontradas

| Período | Lacuna | Por que importa | Prioridade sugerida |
|---|---|---|---|
| Expansão (1970–1990) | Interfaces gráficas (Xerox Alto, Apple Macintosh, Microsoft Windows) | Nenhum evento trata da interface gráfica, que mudou o uso do software por pessoas comuns. | Alta |
| Internet (1990–2010) | Smartphones e sistemas móveis (Android) | A App Store está na planilha, mas o Android só aparece citado no verbete do Linux. | Média |
| Internet (1990–2010) | Controle de versão distribuído (Git) | Ferramenta central da engenharia de software atual; conversa com Linux e software livre. | Média |
| Fundação (1950–1970) | Primeiro sistema operacional ou sistemas de tempo compartilhado | O Unix aparece, mas não o que veio antes dele (Multics, por exemplo). | Baixa |

Cada evento novo precisa seguir as regras do projeto: datas e fatos conferidos em ao menos uma fonte consultável, registrados na planilha antes de virar migração.

## Pendências das imagens

Situação em 28/11/2026 (revisão das 04h): 72 imagens em 59 verbetes, 3 delas provisórias. A coluna "Fotografia histórica" da auditoria separa fotografias, documentos e provisórias.

- **Endereços das imagens**: o Wikimedia Commons deixou de servir de forma confiável miniaturas pedidas por `Special:FilePath?width=N` quando a largura não é uma das padronizadas ou é maior que o original (a auditoria com Playwright acusou 8 imagens que não carregavam). Todas as imagens do Commons passaram a apontar para o arquivo original (até 1280 px) ou para a miniatura padrão de 1280 px, conferidas uma a uma no navegador.
- **Licenças conferidas no Commons em 28/11/2026**: as 3 fotos de IBM 1130 e a do console, o campus da UFRJ, a fila da App Store, Linus Torvalds, as duas capturas do portal do governo e o retrato de Ernesto Haberkorn deixaram de ser provisórias, com autor e licença registrados na aba Mídias.
- **Urna eletrônica**: as fotos do site do TSE não carregam fora do próprio site (bloqueio de uso externo). Foram trocadas pela foto da UE2020 publicada pelo TSE no Wikimedia Commons (domínio público) e pela linha do tempo da Justiça Eleitoral (CC BY-SA 4.0). Não há foto da UE96 com licença verificável.
- **Ainda provisórias (3)**: Patinho Feio (foto do gov.br sem crédito do fotógrafo), logotipo antigo do UOL (marca registrada) e a captura da nova interface do Protheus (material da TOTVS).
- **12 verbetes sem imagem**: ADVPL, TL++, Marco Civil da Internet, ICP-Brasil, Booknet, Cadê, MariTalk e Sabiá, Amazônia IA, FUSP, SOD, SOX e ABES. Todos têm ilustração interativa do museu identificada como tal. Candidatas: fotos da sanção do Marco Civil na Agência Brasil (licença aberta, falta o arquivo com endereço conferível); acervos do NCE/UFRJ, da Poli-USP e do IME/USP, pedindo autorização; foto do Cobra 530 em acervo da Cobra/BB.

Para listar as provisórias: `SELECT url, fonte_url FROM midia WHERE provisoria = TRUE`.

## Números que envelhecem

Os verbetes do Pix, do ChatGPT e do Nubank trazem estatísticas datadas (2024 a 2026). Revise antes da apresentação se houver números novos do Banco Central ou da OpenAI.
