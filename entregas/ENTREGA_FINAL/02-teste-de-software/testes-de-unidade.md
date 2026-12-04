::: {custom-style="Capa"}
**FACULDADE SENAI FATESG**

**CURSO DE ENGENHARIA DE SOFTWARE**

**TESTE DE SOFTWARE**

&nbsp;

&nbsp;

CHRISTIAN AMSBERG JANNER

LUCCA LOPES ARAÚJO

LUCAS VALADARES

&nbsp;

**TESTES DE UNIDADE DO PROJETO MUSEU DO SOFTWARE**

Registro de interações da API: dois testes com JUnit 5 e Mockito

&nbsp;

&nbsp;

&nbsp;

&nbsp;

&nbsp;

&nbsp;

Goiânia

2026
:::

```{=openxml}
<w:p><w:r><w:br w:type="page"/></w:r></w:p>
```

::: {custom-style="Capa"}
CHRISTIAN AMSBERG JANNER

LUCCA LOPES ARAÚJO

LUCAS VALADARES

&nbsp;

**TESTES DE UNIDADE DO PROJETO MUSEU DO SOFTWARE**

Registro de interações da API: dois testes com JUnit 5 e Mockito

&nbsp;
:::

::: {custom-style="Natureza"}
Trabalho apresentado à disciplina de Teste de Software do curso de Engenharia de Software da Faculdade SENAI FATESG, como parte do Projeto Integrador 2026/2.

Professor da disciplina: Reinaldo de Souza Junior

Professora líder do Projeto Integrador: Carmen Cecilia Centeno da Silva
:::

::: {custom-style="Capa"}
&nbsp;

&nbsp;

&nbsp;

Goiânia

2026
:::

```{=openxml}
<w:p><w:r><w:br w:type="page"/></w:r></w:p>
```

```{=openxml}
<w:p><w:pPr><w:jc w:val="center"/></w:pPr><w:r><w:rPr><w:b/></w:rPr><w:t>SUMÁRIO</w:t></w:r></w:p>
<w:p><w:r><w:fldChar w:fldCharType="begin" w:dirty="true"/></w:r><w:r><w:instrText xml:space="preserve"> TOC \o "1-2" \h \z \u </w:instrText></w:r><w:r><w:fldChar w:fldCharType="separate"/></w:r><w:r><w:t>Atualize este campo para gerar o sumário.</w:t></w:r><w:r><w:fldChar w:fldCharType="end"/></w:r></w:p>
```

```{=openxml}
<w:p><w:r><w:br w:type="page"/></w:r></w:p>
```

# Introdução

O Museu do Software é um museu web responsivo sobre a história do software, desenvolvido no Projeto Integrador 2026/2. O sistema é formado por um front-end em Angular e por uma API REST em Java 21 com Spring Boot 3.4, que entrega o acervo e registra as interações dos visitantes.

O registro de interações é um requisito central do projeto: cada ação do visitante (abrir uma tela, um período, um verbete, fazer uma busca) deve ser gravada com **data e hora, tipo de evento, tela e sessão**. Por isso, os dois testes de unidade escolhidos para esta entrega verificam a classe responsável por essa regra, `InteracaoService`.

Este documento apresenta o objetivo de cada teste, o código-fonte completo, o funcionamento e o resultado de uma execução real. A atividade pede dois testes de unidade, e são esses dois o produto desta entrega; os outros 46 testes da API (de unidade e de integração) aparecem só como contexto da execução.

# Contexto: a classe testada

`InteracaoService` recebe um pedido de interação, confere se a sessão existe e grava a interação com a data e a hora do relógio da aplicação. O método testado é `registrar`:

```java
    @Transactional
    public InteracaoResponse registrar(InteracaoRequest pedido) {
        if (!sessoes.existsById(pedido.sessaoId())) {
            throw new RecursoNaoEncontradoException("Sessao nao encontrada: " + pedido.sessaoId());
        }
        Interacao interacao = new Interacao(pedido.sessaoId(), pedido.tipoEvento(), pedido.tela(),
                pedido.alvoTipo(), pedido.alvoId(), agora());
        return InteracaoResponse.de(interacoes.save(interacao));
    }
```

A data e a hora vêm do método `agora()`, que usa um `java.time.Clock` recebido pelo construtor:

```java
    private LocalDateTime agora() {
        return LocalDateTime.now(relogio);
    }
```

Essa decisão de projeto é o que torna a classe testável. Em produção, o Spring injeta o relógio do sistema; no teste, usamos um relógio fixo. Assim, a data gravada é sempre a mesma em qualquer execução, e o teste pode compará-la com um valor exato.

# Técnicas utilizadas

- **JUnit 5 (Jupiter):** anotações `@Test` e `@BeforeEach` e asserções `assertEquals` e `assertThrows`.
- **Mockito:** os dois repositórios (`SessaoRepository` e `InteracaoRepository`) são substituídos por *mocks* (`@Mock`), criados pela extensão `MockitoExtension`. Assim, o teste não depende de banco de dados e verifica só a regra do serviço.
- **Simulação de respostas (*stubbing*):** `when(...).thenReturn(...)` define o que o mock devolve (a sessão existe ou não); `thenAnswer(chamada -> chamada.getArgument(0))` faz o `save` devolver o próprio objeto recebido, como o repositório real faria.
- **Verificação de chamadas:** `verify(...)` confere que o repositório foi chamado; `verify(..., never())` confere que ele não foi chamado.
- **Relógio fixo:** `Clock.fixed(...)` congela a data em 01/12/2026, 15h00 (UTC).
- **Padrão Arrange-Act-Assert (preparar, agir, verificar):** cada teste prepara os mocks, chama o método e confere o resultado.
- **ArgumentCaptor:** captura o objeto que o serviço enviou ao repositório, para inspecionar os campos gravados.

# Código-fonte completo dos testes

Arquivo `api/src/test/java/br/com/museudosoftware/servico/InteracaoServiceTest.java`:

```java
package br.com.museudosoftware.servico;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import br.com.museudosoftware.dominio.AlvoTipo;
import br.com.museudosoftware.dominio.Interacao;
import br.com.museudosoftware.dominio.TipoEvento;
import br.com.museudosoftware.dto.Dtos.InteracaoRequest;
import br.com.museudosoftware.dto.Dtos.InteracaoResponse;
import br.com.museudosoftware.repositorio.InteracaoRepository;
import br.com.museudosoftware.repositorio.SessaoRepository;
import java.time.Clock;
import java.time.Instant;
import java.time.LocalDateTime;
import java.time.ZoneId;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

@ExtendWith(MockitoExtension.class)
class InteracaoServiceTest {

    @Mock
    private SessaoRepository sessoes;

    @Mock
    private InteracaoRepository interacoes;

    private InteracaoService servico;

    @BeforeEach
    void preparar() {
        Clock relogioFixo = Clock.fixed(Instant.parse("2026-12-01T15:00:00Z"), ZoneId.of("UTC"));
        servico = new InteracaoService(sessoes, interacoes, relogioFixo);
    }

    @Test
    void registraInteracaoComDataEHoraDoRelogio() {
        when(sessoes.existsById("sessao-1")).thenReturn(true);
        when(interacoes.save(any(Interacao.class))).thenAnswer(chamada -> chamada.getArgument(0));

        InteracaoResponse resposta = servico.registrar(new InteracaoRequest(
                "sessao-1", TipoEvento.ABRIR_PERIODO, "periodo", AlvoTipo.PERIODO, "internet"));

        ArgumentCaptor<Interacao> capturado = ArgumentCaptor.forClass(Interacao.class);
        verify(interacoes).save(capturado.capture());
        assertEquals(LocalDateTime.of(2026, 12, 1, 15, 0), capturado.getValue().getOcorridoEm());
        assertEquals(TipoEvento.ABRIR_PERIODO, resposta.tipoEvento());
        assertEquals("internet", resposta.alvoId());
    }

    @Test
    void rejeitaInteracaoDeSessaoInexistente() {
        when(sessoes.existsById("fantasma")).thenReturn(false);

        assertThrows(RecursoNaoEncontradoException.class, () -> servico.registrar(new InteracaoRequest(
                "fantasma", TipoEvento.ABRIR_TELA, "inicio", null, null)));

        verify(interacoes, never()).save(any(Interacao.class));
    }
}
```

# Teste 1: registra a interação com a data e a hora do relógio

**Nome:** `registraInteracaoComDataEHoraDoRelogio`

**Objetivo:** garantir que, quando a sessão existe, a interação é gravada com a data e a hora do relógio da aplicação e que os dados do pedido chegam à resposta.

**Funcionamento:**

1. *Preparar:* o mock de sessões responde que `sessao-1` existe; o mock de interações devolve o próprio objeto recebido ao salvar.
2. *Agir:* o teste chama `registrar` com um pedido do tipo `ABRIR_PERIODO`, tela `periodo`, alvo `PERIODO` e identificador `internet`.
3. *Verificar:* o `ArgumentCaptor` captura a interação enviada ao repositório. O teste confere que a data gravada é 01/12/2026 às 15h00 (a do relógio fixo) e que a resposta traz o tipo de evento e o identificador do alvo pedidos.

**Resultado esperado:** o teste passa. Ele falharia se a data passasse a vir de outro lugar (por exemplo, do navegador do visitante) ou se algum campo deixasse de ser copiado do pedido para a interação.

# Teste 2: rejeita a interação de uma sessão inexistente

**Nome:** `rejeitaInteracaoDeSessaoInexistente`

**Objetivo:** garantir que uma interação de uma sessão que não existe é recusada e que nada é gravado.

**Funcionamento:**

1. *Preparar:* o mock de sessões responde que `fantasma` não existe.
2. *Agir e verificar:* `assertThrows` confere que a chamada a `registrar` lança `RecursoNaoEncontradoException`.
3. *Verificar o efeito colateral:* `verify(interacoes, never()).save(...)` prova que o repositório de interações nunca foi chamado.

**Resultado esperado:** o teste passa. Ele falharia se o serviço passasse a aceitar interações órfãs, o que distorceria as estatísticas de uso do museu.

**Alcance deste teste:** ele comprova que o serviço lança a exceção e não grava nada. A conversão dessa exceção na resposta HTTP 404 é feita por outra classe, `ApiExceptionHandler` (método anotado com `@ExceptionHandler(RecursoNaoEncontradoException.class)`, que devolve `HttpStatus.NOT_FOUND`), e por isso não é coberta por um teste de unidade do serviço. Para verificar a resposta HTTP, a equipe incluiu em 28/11/2026 o teste de integração `retorna404ParaInteracaoDeSessaoInexistente`, em `ApiIntegracaoTest`, que envia a requisição pelo MockMvc e espera o status 404. Esse teste foi executado em 03/12/2026 e passou (ver seção "Evidência de execução").

# Evidência de execução

## Execução mais recente (03/12/2026)

Relatório do Surefire (`api/target/surefire-reports/TEST-br.com.museudosoftware.servico.InteracaoServiceTest.xml`), execução de 03/12/2026 às 23h28:

| Teste | Tempo | Resultado |
| --- | --- | --- |
| `registraInteracaoComDataEHoraDoRelogio` | 0,021 s | Aprovado |
| `rejeitaInteracaoDeSessaoInexistente` | 1,636 s | Aprovado |

Resumo do Maven na mesma execução:

```text
[INFO] Tests run: 48, Failures: 0, Errors: 0, Skipped: 0
[INFO] BUILD SUCCESS
```

Os dois testes fizeram parte de um conjunto de 48 testes da API, todos aprovados, já com a busca usando `HashSet` e com o teste de integração `retorna404ParaInteracaoDeSessaoInexistente` (aprovado, 0,010 s). Na mesma execução, a cobertura medida pelo JaCoCo foi de 100% das linhas de `InteracaoService` e de 96,3% das linhas da API; os tempos acima incluem o custo do agente de cobertura. O tempo maior do segundo teste inclui a inicialização do Mockito, que ocorre no primeiro teste executado da classe.

Ambiente: Linux em nuvem disponibilizado por uma ferramenta de inteligência artificial generativa usada pela equipe no desenvolvimento, com OpenJDK 21.0.13 e Apache Maven 3.9.11, em modo offline, com as dependências copiadas do cache Maven do computador de Christian Amsberg Janner. A execução **não** ocorreu em computador dos integrantes. O comando da seção "Como executar" reproduz o resultado no Windows.

## Execução anterior (28/11/2026)

No Windows 11 do computador de Christian Amsberg Janner (Java 21.0.11, Maven 3.9.11), às 15h13, os dois testes também passaram (0,013 s e 0,459 s), num conjunto de 41 testes. Essa execução era anterior à troca para `HashSet` e ao teste de integração do 404, e foi substituída pela de 03/12/2026. A classe testada e os dois testes não mudaram entre as duas execuções.

# Como executar

Na raiz do repositório, no PowerShell:

```text
powershell -ExecutionPolicy Bypass -File .\scripts\verificar.ps1
```

Para rodar só esta classe:

```text
cd api
mvn test -Dtest=InteracaoServiceTest
```

# Considerações finais

Os dois testes cobrem o caminho de sucesso e o principal caminho de erro da regra mais importante da API. Eles rodam em menos de meio segundo, não dependem de banco nem de rede e dão o mesmo resultado em qualquer máquina, graças aos mocks e ao relógio fixo. O projeto tem ainda outros 46 testes, de unidade e de integração, descritos em `docs/testes.md`.
