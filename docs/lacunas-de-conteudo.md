# Lacunas de conteúdo e pendências

Análise da planilha (68 eventos) depois dos Lotes A, B e C. Nada aqui entrou no banco: são recomendações para decidir junto com a orientação.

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

- **Pix:** não foi encontrada imagem com licença clara. A marca do Pix é do Banco Central e tem regras próprias de uso. O verbete usa o fluxo interativo no lugar de imagem.
- **Linus Torvalds (linux, imagem 1):** a licença da foto não foi confirmada. Está marcada como provisória; confirme na página do Commons ou troque antes de publicar.
- **Urna eletrônica (2 imagens do TSE):** provisórias, com direitos do TSE.

Para listar as provisórias: `SELECT url, fonte_url FROM midia WHERE provisoria = TRUE`.

## Números que envelhecem

Os verbetes do Pix e do ChatGPT trazem estatísticas datadas (novembro de 2026). Revise antes da apresentação se houver números novos do Banco Central ou da OpenAI.
