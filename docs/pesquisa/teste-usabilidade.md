# Roteiro de teste de usabilidade

> **Situação em 03/12/2026:** pronto para aplicar. **Nenhuma sessão foi realizada**, e não há resultados. Tudo o que for registrado aqui deve vir de pessoas reais.

## 1. Objetivo

Verificar se pessoas dos três perfis previstos nas personas conseguem, sem ajuda, encontrar informação no museu, navegar entre períodos, verbetes e percursos, conferir as fontes e usar a versão instalada no celular. A avaliação segue as três medidas da ISO 9241-11: eficácia (concluiu a tarefa?), eficiência (em quanto tempo?) e satisfação (questionário SUS).

É uma avaliação **exploratória**, feita para encontrar problemas de uso e priorizar correções. A amostra não permite conclusões estatísticas.

## 2. Participantes

- **Quantidade sugerida:** 5 pessoas; no mínimo 3, se o prazo não permitir mais. Nielsen (2000) defende testes pequenos e repetidos, com cerca de 5 participantes por rodada, por revelarem a maior parte dos problemas graves. Com menos de 5, registre essa limitação no resultado.
- **Perfil:** de preferência 2 estudantes de computação, 1 professor e 2 pessoas sem formação em computação, o mais perto possível das personas (Larissa, Prof. Marcos e Seu Antônio, em [../personas.md](../personas.md)).
- **Critérios:** maiores de 18 anos; não ter participado do desenvolvimento do museu; ao menos 2 participantes usando o próprio celular.
- **Não podem participar:** os integrantes da equipe e quem já tenha visto o museu em detalhe (por exemplo, em ensaios da apresentação).

## 3. Preparação

- [ ] API e app no ar. No celular, siga [../mobile-pwa.md](../mobile-pwa.md), seção "Teste em celular físico".
- [ ] Navegador em janela anônima, sem páginas do museu abertas.
- [ ] Cronômetro e uma ficha por participante (seção 6).
- [ ] Texto de consentimento lido em voz alta (seção 4).
- [ ] Uma pessoa da equipe conduz e outra anota, se possível.

## 4. Abertura e consentimento

> Obrigado por participar. Vou pedir algumas tarefas no Museu do Software. Estamos testando o site, não você: se algo for difícil, é um problema do site. Pense em voz alta enquanto usa: diga o que está procurando e o que espera que aconteça. Não vou gravar áudio nem vídeo, e não vou anotar seu nome, só um código. Você pode parar quando quiser. Podemos começar?

Só comece depois de um "sim" claro. Se a pessoa não concordar, não aplique.

## 5. Tarefas

Leia uma tarefa por vez, sempre com as mesmas palavras. Não ajude, a não ser que a pessoa fique travada por mais de 2 minutos; nesse caso, registre "com ajuda". Não diga onde clicar nem use nomes de menus que não estejam na tarefa.

| # | Tarefa (dizer ao participante) | Concluída quando | Tempo-alvo |
| --- | --- | --- | --- |
| T1 | "Descubra em que ano o Pix foi lançado." | Diz 2020, a partir do verbete | 1 min |
| T2 | "Encontre um sistema operacional criado no Brasil e abra a página dele." | Abre o verbete de SOX, PLURIX, Tropix, SOD ou SOCO | 2 min |
| T3 | "Veja quais acontecimentos aparecem no período em que a internet chegou ao Brasil." | Abre o período Internet | 1 min |
| T4 | "Na linha do tempo, deixe visíveis só os acontecimentos brasileiros." | Liga o filtro do Brasil | 1 min |
| T5 | "Abra um percurso guiado e avance até o terceiro item." | Chega ao 3º item de qualquer percurso | 2 min |
| T6 | "No verbete do Unix, vá direto para a parte que fala do legado." | Usa o sumário "Nesta página" ou rola até a seção "Legado" | 1 min |
| T7 | "Descubra de onde veio a informação de um verbete." | Chega à lista "Fontes para consulta" de qualquer verbete | 1 min |
| T8 | "No verbete sobre o trabalho de Turing, use a máquina interativa e execute alguns passos." | Executa ao menos 3 passos | 2 min |
| T9 (celular) | "Instale o museu na tela inicial do celular, como um aplicativo." | Ícone na tela inicial, e o museu abre sem a barra do navegador | 3 min |
| T10 (celular) | "Ligue o modo avião e abra de novo um verbete que você já visitou." | O verbete abre; num verbete não visitado, aparece o aviso de sem conexão | 1 min |

## 6. Ficha por participante

Copie este bloco para cada participante. Registre o que a pessoa **fez e disse**; interpretações vão no campo separado.

```text
Participante: P__    Data: __/__/2026    Condutor: ________   Anotador: ________
Perfil: ( ) estudante ( ) professor ( ) sem formação em computação
Aparelho: ( ) computador  ( ) celular próprio  ( ) celular da equipe — modelo: __________
Sistema e navegador: ____________________   Já conhecia o museu? ( ) sim ( ) não

Tarefa | Concluiu? (S / N / com ajuda) | Tempo (min:s) | Caminho seguido e erros | O que a pessoa disse
T1     |                                |               |                         |
T2     |                                |               |                         |
T3     |                                |               |                         |
T4     |                                |               |                         |
T5     |                                |               |                         |
T6     |                                |               |                         |
T7     |                                |               |                         |
T8     |                                |               |                         |
T9     |                                |               |                         |
T10    |                                |               |                         |

Dificuldades observadas (comportamento, por exemplo: "voltou três vezes ao menu"):
_______________________________________________________________

Interpretação do avaliador (separada da observação):
_______________________________________________________________
```

## 7. Perguntas depois das tarefas

Faça na ordem, sem sugerir respostas. Anote as palavras da pessoa.

1. O que foi mais fácil de fazer? E o mais difícil?
2. Em algum momento você não soube o que fazer ou onde estava? Quando?
3. Alguma palavra, botão ou ícone não ficou claro?
4. Você usaria as informações do museu num trabalho ou numa aula? Por quê?
5. (Celular) Usar o museu instalado foi diferente de usar no navegador? Em quê?
6. Se pudesse mudar uma coisa, o que mudaria?

## 8. Questionário SUS

Aplicar depois das perguntas, em papel ou formulário. Escala de 1 (discordo totalmente) a 5 (concordo totalmente). Versão em português das dez afirmações de Brooke (1996).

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

Cálculo: itens ímpares valem (resposta − 1); itens pares valem (5 − resposta). Some e multiplique por 2,5. O resultado vai de 0 a 100. Na literatura, 68 costuma ser citado como valor médio de referência (Sauro, 2011). Com 3 a 5 participantes, apresente cada pontuação e a mediana, sem tratar a média como medida precisa.

## 9. Critérios de avaliação

Definidos **antes** da aplicação, para não ajustar a meta ao resultado:

| Medida | Como calcular | Referência para a discussão |
| --- | --- | --- |
| Eficácia por tarefa | Participantes que concluíram sem ajuda ÷ participantes que tentaram | Tarefa que menos da metade conclui sem ajuda indica problema grave |
| Eficiência | Tempo mediano por tarefa, comparado ao tempo-alvo | Mediana acima do dobro do tempo-alvo indica problema |
| Satisfação | Pontuação SUS de cada participante e mediana | Comparar com o valor de referência citado; não é aprovação nem reprovação |
| Gravidade dos problemas | Escala de 0 a 4 de Nielsen: 0 não é problema; 1 cosmético; 2 pequeno; 3 grande; 4 catastrófico | Problemas de gravidade 3 e 4 entram na lista de correções |

## 10. Como registrar as dificuldades

- Cada dificuldade observada vira uma linha na tabela de problemas (seção 11), com a tarefa e os códigos dos participantes que a tiveram.
- Relacione cada problema a uma heurística de Nielsen, como na avaliação heurística de [../ihc.md](../ihc.md), seção 5.
- Problemas vistos por mais de um participante têm prioridade.
- Não registre sugestões da equipe como se fossem falas dos participantes.

## 11. Modelo de apresentação dos resultados

Copie para [../ihc.md](../ihc.md), seção 1, depois da aplicação.

```text
Teste de usabilidade aplicado em __/__/2026 a __ participantes (__ estudantes, __ professores,
__ sem formação em computação; __ no computador e __ no celular).
Limitações: amostra pequena e de conveniência; resultados exploratórios.
```

| Tarefa | Concluíram sem ajuda | Com ajuda | Não concluíram | Tempo mediano | Tempo-alvo |
| --- | --- | --- | --- | --- | --- |
| T1 | | | | | 1 min |
| ... | | | | | |

| Participante | Perfil | Aparelho | SUS |
| --- | --- | --- | --- |
| P1 | | | |
| ... | | | |
| **Mediana** | | | |

| Problema encontrado | Tarefa | Participantes | Heurística | Gravidade (0–4) | Correção proposta | Corrigido? |
| --- | --- | --- | --- | --- | --- | --- |
| | | | | | | |

Em seguida, as principais falas (curtas, entre aspas, com o código do participante) e as decisões tomadas a partir delas.

## Referências

BROOKE, J. SUS: a "quick and dirty" usability scale. In: JORDAN, P. W. *et al.* (ed.). *Usability evaluation in industry*. London: Taylor & Francis, 1996. p. 189-194.

NIELSEN, J. Why you only need to test with 5 users. *Nielsen Norman Group*, 2000. Disponível em: https://www.nngroup.com/articles/why-you-only-need-to-test-with-5-users/.

SAURO, J. *A practical guide to the System Usability Scale*. Denver: Measuring Usability, 2011.
