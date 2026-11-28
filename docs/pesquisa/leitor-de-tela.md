# Checklist de verificação com leitores de tela

A revisão automática (axe-core) e a navegação por teclado já foram verificadas ([../ihc.md](../ihc.md), seção 6). Este checklist cobre o que só um leitor de tela real mostra. **Não foi aplicado até 28/11/2026.**

| Leitor | Plataforma | Como ligar |
| --- | --- | --- |
| NVDA (gratuito) | Windows + Chrome ou Firefox | Instalar em nvaccess.org; Ctrl+Alt+N liga |
| TalkBack | Android + Chrome | Configurações → Acessibilidade → TalkBack |
| VoiceOver | iPhone + Safari | Ajustes → Acessibilidade → VoiceOver |

Comandos básicos: no NVDA, H pula entre títulos, D entre regiões, Tab entre links e botões; no TalkBack e no VoiceOver, deslize para a direita para avançar e toque duas vezes para ativar.

## Verificações

Marque OK, Problema ou N/A e descreva o problema.

| # | Verificação | NVDA | TalkBack | VoiceOver | Observação |
| --- | --- | --- | --- | --- | --- |
| 1 | Ao abrir o site, o título da página é lido ("Museu do Software") | | | | |
| 2 | O link "Pular para o conteúdo" é o primeiro item e leva ao conteúdo principal | | | | |
| 3 | O menu é anunciado como navegação, e o item da página atual é identificado | | | | |
| 4 | Na barra inferior do celular, cada botão tem nome (Início, Linha do tempo, Buscar, Percursos, Mais) | | | | |
| 5 | O botão "Mais" informa se o menu está aberto ou fechado | | | | |
| 6 | Ao trocar de página, o novo título é anunciado | | | | |
| 7 | A navegação por títulos (H) segue a ordem lógica: um título principal por página | | | | |
| 8 | Imagens dos verbetes têm descrição; ícones decorativos não são lidos | | | | |
| 9 | Links de fonte avisam que abrem em nova aba | | | | |
| 10 | O sumário "Nesta página" anuncia que pode ser expandido | | | | |
| 11 | A busca (Ctrl+K no computador) abre um diálogo, e o foco vai para o campo de texto | | | | |
| 12 | Os resultados da busca são anunciados (quantidade ou lista) | | | | |
| 13 | Os interativos podem ser operados e o resultado de cada passo é lido (máquina de Turing, Pix, CPF) | | | | |
| 14 | O botão de tema informa a ação ("Mudar para o modo claro/escuro") | | | | |
| 15 | Os avisos "Sem conexão" e "Há uma versão nova" são lidos sem tirar o foco do lugar | | | | |
| 16 | Mensagens de erro (página inexistente, servidor fora do ar) são lidas | | | | |
| 17 | Com zoom de 200% (ou fonte grande no celular), nada fica cortado nem sobreposto | | | | |

## Registro

```text
Data: __/__/2026   Avaliador: ________   Leitor e versão: ____________
Aparelho e sistema: ____________   Navegador e versão: ____________
Páginas percorridas: ____________________________________________
Problemas encontrados (número da verificação, página, o que aconteceu):
_________________________________________________________________
```
