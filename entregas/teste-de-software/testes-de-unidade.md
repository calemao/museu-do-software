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

Professor(a) da disciplina: [preencher]

Professora líder do Projeto Integrador: Carmen Cecilia Centeno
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

Este documento apresenta o objetivo de cada teste, o código-fonte completo, o funcionamento e o resultado de uma execução real.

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
- **Mockito:** os dois repositórios (`SessaoRepository` e `InteracaoRepository`) são substituídos por *mocks* (`@Mock`). Assim, o teste não depende de banco de dados e verifica só a regra do serviço.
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

**Alcance deste teste:** ele comprova que o serviço lança a exceção e não grava nada. A conversão dessa exceção na resposta HTTP 404 é feita por outra classe, `ApiExceptionHandler` (método anotado com `@ExceptionHandler(RecursoNaoEncontradoException.class)`, que devolve `HttpStatus.NOT_FOUND`), e por isso não é coberta por um teste de unidade do serviço. Para verificar a resposta HTTP, a equipe incluiu em 28/11/2026 o teste de integração `retorna404ParaInteracaoDeSessaoInexistente`, em `ApiIntegracaoTest`, que envia a requisição pelo MockMvc e espera o status 404. **Esse teste ainda não foi executado** (ver seção "Evidência de execução").

# Evidência de execução

Os testes foram executados pelo script `scripts/verificar.ps1`, que roda `mvn test` no módulo da API. Trecho real do registro gerado em `.verificacao/resultado.log`:

```text
[INFO] Running br.com.museudosoftware.servico.InteracaoServiceTest
[INFO] Tests run: 2, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.474 s
       -- in br.com.museudosoftware.servico.InteracaoServiceTest
[INFO] Tests run: 41, Failures: 0, Errors: 0, Skipped: 0
[INFO] BUILD SUCCESS
[INFO] Finished at: 2026-11-28T15:13:29-03:00
```

Relatório do Surefire (`api/target/surefire-reports/TEST-br.com.museudosoftware.servico.InteracaoServiceTest.xml`):

| Teste | Tempo | Resultado |
| --- | --- | --- |
| `registraInteracaoComDataEHoraDoRelogio` | 0,013 s | Aprovado |
| `rejeitaInteracaoDeSessaoInexistente` | 0,459 s | Aprovado |

Ambiente da execução: Windows 11, Java 21.0.11 (OpenJDK), Apache Maven 3.9.11, no computador de Christian Amsberg Janner, em 28/11/2026 às 15h13. Os dois testes fizeram parte de um conjunto de 41 testes da API, todos aprovados nessa execução. O tempo maior do segundo teste inclui a inicialização do Mockito, que ocorre no primeiro teste executado da classe.

**Validade da evidência para a versão atual:**

- A classe testada (`InteracaoService`) e o arquivo de testes (`InteracaoServiceTest`) não foram alterados desde 27/11/2026. O código mostrado neste documento é o mesmo que foi executado às 15h13.
- Depois dessa execução, duas mudanças foram feitas em outras partes da API: a busca passou a usar `HashSet` (classe `CatalogoService`, às 17h21) e foi incluído o teste de integração do status 404. **O conjunto completo ainda não foi executado depois dessas mudanças.** O resultado "41 testes, 0 falhas" vale para a versão anterior.
- A nova execução deve ser feita com `scripts\verificar.ps1`. Quando houver resultado, ele deve substituir ou complementar esta seção, com data, hora e o número de testes (42 esperados).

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

Os dois testes cobrem o caminho de sucesso e o principal caminho de erro da regra mais importante da API. Eles rodam em menos de meio segundo, não dependem de banco nem de rede e dão o mesmo resultado em qualquer máquina, graças aos mocks e ao relógio fixo. O projeto tem ainda outros testes, de unidade e de integração (39 na execução de 28/11/2026, mais o teste de integração do status 404 incluído depois), descritos em `docs/testes.md`.
