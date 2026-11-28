# Lacunas de conteúdo e pendências

Análise da planilha (68 eventos). Desde a rodada de complementação de 27/11/2026, todos os 68 verbetes têm texto ampliado; veja `docs/auditoria-verbetes.md`. Nada aqui entrou no banco: são recomendações para decidir junto com a orientação.

## Por que nenhum evento novo foi adicionado agora

Os eventos vêm da migração versionada `V3__conteudo_inicial.sql`, gerada pela planilha e já aplicada no banco local. Ela não pode mudar. Um evento novo exigiria linha nova na aba Eventos e uma migração `V5` só com os novos registros, o que muda o fluxo de geração (`gerar_seed.py` hoje escreve a V3 inteira). Vale fazer só se a lacuna for essencial para a apresentação.

## Lacunas encontradas

| Período | Lacuna | Por que importa | Prioridade sugerida |
|---|---|---|---|
| Expansão (1970–1990) | Interfaces gráficas (Xerox Alto, Apple Macintosh, Microsoft Windows) | Nenhum evento trata da interface gráfica, que mudou o uso do software por pessoas comuns. | Alta |
| Internet (1990–2010) | Smartphones e sistemas móveis (Android) | A App Store está na planilha, mas o Android só aparece citado no verbete do Linux. | Média |
| Internet (1990–2010) | Controle de versão distribuído (Git) | Ferramenta central da engenharia de software atual; conversa com Linux e software livre. | Média |
| Fundação (1950–1970) | Primeiro sistema operacional ou sistemas de tempo compartilhado | O Unix aparece, mas não o que veio antes dele (Multics, por exemplo). | Baixa |

Cada evento novo precisa seguir as regras do projeto: datas e fatos conferidos em ao menos uma fonte consultável, registrados na planilha antes de virar migração.

## Pendências das imagens

- **37 verbetes sem fotografia.** Usam apenas uma ilustração explicativa do app (diagrama interativo). A lista está em `docs/auditoria-verbetes.md` (coluna "Imagens" igual a 0). Boas candidatas a foto: Agência Brasil e gov.br (licenças abertas) para leis e serviços públicos; acervos do NCE/UFRJ, da Poli-USP e da PUC-Rio, pedindo autorização.
- **Licença não conferida (7 imagens do Wikimedia Commons).** O arquivo existe, mas o tipo de licença e o autor não puderam ser conferidos daqui. Estão marcadas como provisórias, com "tipo não conferido". Basta abrir a página de origem, copiar autor e licença para a aba Mídias e trocar Provisória para "Não".
- **Patinho Feio:** foto do gov.br sem crédito do fotógrafo. Provisória.
- **Linus Torvalds:** licença não confirmada. Provisória.
- **Urna eletrônica (2 imagens do TSE):** direitos do TSE. Provisórias.
- **Pix:** sem imagem com licença clara; usa o fluxo interativo.

Para listar as provisórias: `SELECT url, fonte_url FROM midia WHERE provisoria = TRUE`.

## Números que envelhecem

Os verbetes do Pix, do ChatGPT e do Nubank trazem estatísticas datadas (2024 a 2026). Revise antes da apresentação se houver números novos do Banco Central ou da OpenAI.
