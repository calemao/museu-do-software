package br.com.museudosoftware.controlador;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.text.Collator;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.web.servlet.MockMvc;

/**
 * Regras que os testes anteriores so conferiam pelo codigo HTTP: filtros da linha do tempo,
 * agrupamento e ausencia de repeticao na busca, e gravacao das interacoes no banco.
 */
@SpringBootTest(properties = "spring.datasource.url=jdbc:h2:mem:filtros;MODE=PostgreSQL;DB_CLOSE_DELAY=-1")
@AutoConfigureMockMvc
class BuscaFiltrosEInteracoesTest {

    @Autowired
    private MockMvc mvc;

    @Autowired
    private ObjectMapper json;

    @Autowired
    private JdbcTemplate jdbc;

    private JsonNode api(String caminho) throws Exception {
        String corpo = mvc.perform(get(caminho)).andExpect(status().isOk())
                .andReturn().getResponse().getContentAsString();
        return json.readTree(corpo);
    }

    private static String normalizar(String texto) {
        return Normalizer.normalize(texto == null ? "" : texto, Normalizer.Form.NFD)
                .replaceAll("\\p{M}", "").toLowerCase(Locale.ROOT);
    }

    @Test
    void filtroBrasilDevolveSoEventosDaQueleLadoESomaOTotal() throws Exception {
        int total = api("/api/eventos").size();
        JsonNode brasileiros = api("/api/eventos?brasil=true");
        JsonNode outros = api("/api/eventos?brasil=false");

        assertThat(brasileiros.size()).isPositive();
        assertThat(outros.size()).isPositive();
        brasileiros.forEach(e -> assertThat(e.path("brasil").asBoolean()).as(e.path("slug").asText()).isTrue());
        outros.forEach(e -> assertThat(e.path("brasil").asBoolean()).as(e.path("slug").asText()).isFalse());
        assertThat(brasileiros.size() + outros.size()).isEqualTo(total);
    }

    @Test
    void filtroPorEixoDevolveSoEventosDoEixoEEixoDesconhecidoDevolveListaVazia() throws Exception {
        int total = api("/api/eventos").size();
        int soma = 0;
        for (JsonNode eixo : api("/api/eixos")) {
            String slug = eixo.path("slug").asText();
            JsonNode doEixo = api("/api/eventos?eixo=" + slug);
            doEixo.forEach(e -> assertThat(e.path("eixoSlug").asText()).as(e.path("slug").asText()).isEqualTo(slug));
            soma += doEixo.size();
        }
        assertThat(soma).isEqualTo(total);
        assertThat(api("/api/eventos?eixo=eixo-que-nao-existe").size()).isZero();
        // filtros combinados: brasileiros de um eixo sao a intersecao dos dois filtros
        String primeiro = api("/api/eixos").get(0).path("slug").asText();
        api("/api/eventos?brasil=true&eixo=" + primeiro).forEach(e -> {
            assertThat(e.path("brasil").asBoolean()).isTrue();
            assertThat(e.path("eixoSlug").asText()).isEqualTo(primeiro);
        });
    }

    @Test
    void buscaPorRelevanciaNaoRepeteEventosEPoeTituloOuResumoAntesDoTextoAmpliado() throws Exception {
        for (String termo : List.of("linux", "brasil", "software")) {
            JsonNode eventos = api("/api/busca?q=" + termo).path("eventos");
            assertThat(eventos.size()).as(termo).isPositive();

            List<String> slugs = new ArrayList<>();
            eventos.forEach(e -> slugs.add(e.path("slug").asText()));
            assertThat(new HashSet<>(slugs)).as("sem repeticao: " + termo).hasSize(slugs.size());

            // depois do primeiro achado so no texto ampliado, nao pode aparecer achado no titulo ou no resumo
            boolean passouParaTexto = false;
            for (JsonNode e : eventos) {
                boolean noResumo = normalizar(e.path("titulo").asText()).contains(termo)
                        || normalizar(e.path("resumo").asText()).contains(termo);
                if (!noResumo) {
                    passouParaTexto = true;
                } else {
                    assertThat(passouParaTexto).as("ordem por relevancia em '" + termo + "': " + e.path("slug").asText()).isFalse();
                }
            }
        }
    }

    @Test
    void interacaoFicaGravadaNoBancoComTipoTelaSessaoEHorarioDoServidor() throws Exception {
        String resposta = mvc.perform(post("/api/sessoes").contentType(MediaType.APPLICATION_JSON).content("{}"))
                .andExpect(status().isCreated())
                .andReturn().getResponse().getContentAsString();
        String sessaoId = json.readTree(resposta).path("id").asText();

        mvc.perform(post("/api/interacoes")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"sessaoId\":\"" + sessaoId + "\",\"tipoEvento\":\"ABRIR_EVENTO\",\"tela\":\"evento\","
                                + "\"alvoTipo\":\"EVENTO\",\"alvoId\":\"urna-eletronica-brasileira\","
                                + "\"ocorridoEm\":\"1999-01-01T00:00:00\"}"))
                .andExpect(status().isCreated());

        Map<String, Object> linha = jdbc.queryForMap(
                "SELECT tipo_evento, tela, alvo_tipo, alvo_id, ocorrido_em FROM interacao WHERE sessao_id = ?", sessaoId);
        assertThat(linha.get("TIPO_EVENTO")).isEqualTo("ABRIR_EVENTO");
        assertThat(linha.get("TELA")).isEqualTo("evento");
        assertThat(linha.get("ALVO_TIPO")).isEqualTo("EVENTO");
        assertThat(linha.get("ALVO_ID")).isEqualTo("urna-eletronica-brasileira");
        // o horario vem do servidor, nao do corpo enviado pelo cliente
        assertThat(linha.get("OCORRIDO_EM").toString()).doesNotStartWith("1999");
    }

    @Test
    void corpoComTipoDeEventoInexistenteViraErro400ComMensagem() throws Exception {
        mvc.perform(post("/api/interacoes")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"sessaoId\":\"x\",\"tipoEvento\":\"APAGAR_TUDO\",\"tela\":\"inicio\"}"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.detail").value("Corpo da requisicao ausente ou com valor invalido"));
        mvc.perform(post("/api/interacoes").contentType(MediaType.APPLICATION_JSON).content("{nao e json"))
                .andExpect(status().isBadRequest());
    }

    /** Sem ordem fixa, H2 e PostgreSQL devolviam fontes e personagens em ordens diferentes (achado da comparacao). */
    @Test
    void fontesPersonagensETecnologiasTemOrdemAlfabeticaFixa() throws Exception {
        Collator ptBr = Collator.getInstance(Locale.of("pt", "BR"));
        ptBr.setStrength(Collator.SECONDARY);
        emOrdem(api("/api/fontes"), "titulo", "url", ptBr);
        emOrdem(api("/api/personagens"), "nome", "slug", ptBr);
        emOrdem(api("/api/tecnologias"), "nome", "slug", ptBr);
        for (String slug : List.of("unix", "fortran", "patinho-feio")) {
            JsonNode evento = api("/api/eventos/" + slug);
            emOrdem(evento.path("fontes"), "titulo", "url", ptBr);
            emOrdem(evento.path("personagens"), "nome", "slug", ptBr);
            emOrdem(evento.path("tecnologias"), "nome", "slug", ptBr);
        }
    }

    private static void emOrdem(JsonNode lista, String campo, String desempate, Collator ptBr) {
        for (int i = 1; i < lista.size(); i++) {
            JsonNode a = lista.get(i - 1), b = lista.get(i);
            int c = ptBr.compare(a.path(campo).asText(), b.path(campo).asText());
            if (c == 0) {
                c = a.path(desempate).asText().compareTo(b.path(desempate).asText());
            }
            assertThat(c).as(campo + ": " + a.path(campo).asText() + " antes de " + b.path(campo).asText()).isLessThanOrEqualTo(0);
        }
    }
}
