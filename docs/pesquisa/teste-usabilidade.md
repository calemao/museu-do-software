# Roteiro de teste de usabilidade

Base: ISO 9241-11 (eficácia, eficiência e satisfação). Tempo por participante: 15 a 20 minutos. Participantes: 3 a 5, de preferência dos três perfis das personas (estudante, professor, visitante).

## Antes de começar

- [ ] API e app rodando (ou o túnel HTTPS, se for no celular do participante).
- [ ] Navegador em janela anônima, tema padrão, sem páginas abertas do museu.
- [ ] Cronômetro e esta ficha impressa ou aberta.
- [ ] Anotar o aparelho usado (computador ou modelo do celular).

Texto de abertura sugerido:

> Obrigado por participar. Vou pedir algumas tarefas no Museu do Software. Estamos testando o site, não você: se algo for difícil, é um problema do site. Pense em voz alta enquanto usa, diga o que está procurando e o que espera que aconteça. Você pode parar quando quiser. Posso anotar suas respostas, sem seu nome?

## Tarefas

Leia uma tarefa por vez. Não ajude, a não ser que a pessoa fique travada por mais de 2 minutos (registre como "com ajuda").

| # | Tarefa (como dizer ao participante) | Concluída quando | Tempo-alvo |
| --- | --- | --- | --- |
| T1 | "Descubra em que ano o Pix foi lançado." | Diz o ano mostrado no verbete do Pix | 1 min |
| T2 | "Encontre um sistema operacional criado no Brasil e abra a página dele." | Abre um verbete de SO brasileiro (SOX, Plurix, Tropix, SOD, SOCO) | 2 min |
| T3 | "Veja quais acontecimentos aparecem no período em que a internet chegou ao Brasil." | Abre o período Internet | 1 min |
| T4 | "Abra um percurso guiado e avance até o terceiro item." | Chega ao 3º item de qualquer percurso | 2 min |
| T5 | "No verbete do Unix, vá direto para a parte que fala do legado." | Usa o sumário ou rola até a seção | 1 min |
| T6 | "Descubra de onde veio a informação de um verbete (a fonte)." | Abre a lista de fontes de qualquer verbete | 1 min |
| T7 | "Use o interativo da máquina de Turing e execute alguns passos." | Executa ao menos 3 passos | 2 min |
| T8 (celular) | "Instale o museu como aplicativo." | Ícone na tela inicial | 3 min |
| T9 (celular) | "Com o modo avião ligado, abra de novo um verbete que você já visitou." | O verbete abre | 1 min |

## Ficha por participante

Copie este bloco para cada participante.

```text
Participante: P__    Data: __/__/2026    Perfil: ( ) estudante ( ) professor ( ) visitante
Aparelho: ( ) computador  ( ) celular — modelo: ____________  Navegador: ____________
Já conhecia o museu? ( ) sim ( ) não

Tarefa | Concluiu? (S / N / com ajuda) | Tempo | Erros ou desvios | Comentários da pessoa
T1     |                                |       |                  |
T2     |                                |       |                  |
T3     |                                |       |                  |
T4     |                                |       |                  |
T5     |                                |       |                  |
T6     |                                |       |                  |
T7     |                                |       |                  |
T8     |                                |       |                  |
T9     |                                |       |                  |

Dificuldades observadas (o que a pessoa fez):
_______________________________________________________________

Interpretação do avaliador (separada da observação):
_______________________________________________________________
```

## Questionário SUS (System Usability Scale)

Aplicar ao final. Escala de 1 (discordo totalmente) a 5 (concordo totalmente).

| # | Afirmação | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | Eu acho que gostaria de usar este site com frequência. | | | | | |
| 2 | Achei o site desnecessariamente complexo. | | | | | |
| 3 | Achei o site fácil de usar. | | | | | |
| 4 | Acho que precisaria de ajuda de uma pessoa técnica para usar este site. | | | | | |
| 5 | Achei que as funções do site estão bem integradas. | | | | | |
| 6 | Achei que o site tem muita inconsistência. | | | | | |
| 7 | Imagino que a maioria das pessoas aprenderia a usar este site rapidamente. | | | | | |
| 8 | Achei o site muito complicado de usar. | | | | | |
| 9 | Eu me senti confiante usando o site. | | | | | |
| 10 | Precisei aprender muitas coisas antes de conseguir usar o site. | | | | | |

Cálculo: itens ímpares valem (resposta − 1); itens pares valem (5 − resposta). Some e multiplique por 2,5. O resultado vai de 0 a 100; na literatura do SUS, 68 costuma ser citado como valor médio de referência.

## Consolidação

| Medida | Como calcular | Resultado |
| --- | --- | --- |
| Eficácia | Tarefas concluídas sem ajuda ÷ tarefas tentadas | *(preencher)* |
| Eficiência | Tempo mediano por tarefa; comparar com o tempo-alvo | *(preencher)* |
| Satisfação | Média do SUS | *(preencher)* |

| Problema encontrado | Tarefa | Quantos participantes | Heurística relacionada | Gravidade (0–4) | Correção proposta |
| --- | --- | --- | --- | --- | --- |
| *(preencher)* | | | | | |
