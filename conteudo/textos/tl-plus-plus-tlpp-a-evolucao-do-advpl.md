@@ fontes
TLPP x AdvPL || TOTVS Development Network (TDN) || Documentação técnica || || https://tdn.totvs.com/display/tec/TLPP+x+AdvPL
Nomes longos (TLPP) || TOTVS Development Network (TDN) || Documentação técnica || || https://tdn.totvs.com/display/tec/Nomes+longos
PROBAT: testes em TLPP || TOTVS Development Network (TDN) || Documentação técnica || || https://tdn.totvs.com/display/tec/PROBAT
Nova interface do Protheus com PO UI || TOTVS (TDN) || Documentação técnica || 2020 || https://tdn.totvs.com/display/framework/Nova+interface+do+Protheus+com+PO+UI
Nova linguagem TL++ || Ethosx || Notícia de parceiro || 2019 || https://ethosx.com/nova-linguagem-tl/
TOTVS CodeAnalysis – Regra do TL++ || Fórum TOTVS Developers || Fórum técnico || 2019 || https://devforum.totvs.com.br/465-totvs-codeanalysis---regra-do-tl
Binário Harpia – ERP Protheus || 2F Consultoria || Artigo técnico || 2021 || https://www.2fconsultoria.com.br/2021/10/binario-harpia-erp-protheus-totvs/
AdvPL – As vantagens de se manter uma linguagem proprietária || Ricardo Mansano, TOTVS Developers || Apresentação técnica || 2020 || https://speakerdeck.com/totvsdevelopers/advpl-as-vantagens-de-se-manter-uma-linguagem-proprietaria
@@ texto
## Uma linguagem nova sem abandonar a antiga

Duas décadas depois do lançamento do [ADVPL](/evento/advpl-advanced-protheus-language), a TOTVS enfrentava um problema conhecido de quem mantém sistemas grandes: atrair desenvolvedores acostumados a linguagens modernas sem jogar fora o código que sustentava os sistemas dos clientes.

A resposta, apresentada em **2019**, foi o **TL++** (também escrito **TLPP**, de *TOTVS Language Plus Plus*). Segundo a documentação técnica da TOTVS, é uma linguagem projetada **a partir do ADVPL**: os recursos tradicionais continuam disponíveis, e recursos de outras linguagens vão sendo acrescentados.

> **Quando, exatamente?** Em fevereiro de 2019, o fórum técnico da TOTVS já discutia regras de análise de código para fontes `.tlpp`, e em agosto do mesmo ano parceiros divulgavam o anúncio da nova linguagem. O mês do lançamento oficial não foi confirmado em fonte da própria TOTVS, por isso o museu exibe apenas o ano.

[[imagem 1]]

## ADVPL e TL++ não são a mesma coisa

É comum ver as duas tratadas como nomes diferentes da mesma linguagem. Não são. O TL++ aceita o estilo do ADVPL, mas acrescenta regras e recursos que o ADVPL não tem, e cada fonte declara a que linguagem pertence pela extensão do arquivo:

[[interativo advpl-tlpp]]

As mudanças mais visíveis:

- **Tipagem.** Variáveis, parâmetros e retornos podem ter o tipo declarado, e o compilador passa a apontar incompatibilidades de tipo antes da execução, erros que no ADVPL só apareciam com o programa rodando.
- **Nomes longos.** Até 255 caracteres para variáveis, funções e classes, contra o limite de 10 caracteres dos fontes ADVPL, segundo o TDN.
- **Namespaces.** Rotinas de equipes ou produtos diferentes podem ter o mesmo nome sem conflito.
- **Encapsulamento e orientação a objetos** mais completos, com controle de visibilidade de propriedades e métodos estáticos.
- **Anotações**, usadas por exemplo para publicar uma função como serviço REST, e suporte nativo a **JSON**.
- **Testes automatizados.** O PROBAT, ferramenta nativa do núcleo do TL++, cria e executa testes; para testar um fonte ADVPL, o teste precisa ser escrito em TL++.

```tlpp Exemplo do TDN: nomes longos (trecho)
#include 'tlpp-core.th'

Function u_teste_de_nome_longo()
  local variavel_com_nome_longo_1
  local variavel_com_nome_longo_2
  variavel_com_nome_longo_1 := 'var1'
  // ...
Return
```

```tlpp Exemplo didático: namespace e tipos declarados
#include 'tlpp-core.th'

namespace museu.exemplos

Function u_saudacao(cNome as character) as character
  Local cTexto as character
  cTexto := "Olá, " + cNome
Return cTexto
```

O segundo exemplo foi escrito para o museu, com a sintaxe de tipos e namespaces descrita na documentação; o primeiro é reproduzido da página do TDN sobre nomes longos.

## Convivência com o código existente

A regra definida pela TOTVS é de convivência: produtos já feitos em ADVPL **não precisam ser migrados**, e fontes novos são orientados a ser escritos em TL++. As duas linguagens rodam no mesmo servidor de aplicação e no mesmo repositório. Um fonte ADVPL pode chamar uma função TL++ de nome longo pela função `tlpp.call()`.

Com o servidor de aplicação de codinome **Harpia** (versão 20.3, associado ao release 12.1.33 do Protheus), a camada **REST 2.0**, escrita em TL++, passou a substituir o REST anterior em ADVPL, segundo consultorias do ecossistema.

## O TL++ hoje

O TL++ é a base das partes mais novas do ecossistema TOTVS. A nova interface do [Protheus](/evento/do-siga-advanced-ao-erp-protheus), anunciada em 2020, tem *front-end* em Angular com a biblioteca PO UI e *back-end* REST que aceita tanto as APIs tradicionais em ADVPL quanto as novas em TL++.

[[imagem 2]]

## Por que está no museu

A passagem do ADVPL para o TL++ mostra como uma linguagem envelhece e se renova dentro de um produto vivo: em vez de uma ruptura, uma evolução gradual que preserva o investimento dos clientes. O mesmo dilema apareceu, em outra escala, na passagem do C para o C++ e na evolução do [Java](/evento/java), que também acrescentaram recursos sem quebrar o código antigo.

## Linha do tempo

:: 1999 | Lançamento do ADVPL.
:: 2019 | O TL++ é apresentado como evolução do ADVPL.
:: 2020 | Nova interface do Protheus em Angular com back-end REST em ADVPL e TL++.
:: 2021 | Servidor de aplicação Harpia e REST 2.0 em TL++.
