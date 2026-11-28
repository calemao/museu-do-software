package br.com.museudosoftware.controlador;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.TestPropertySource;
import org.springframework.test.web.servlet.MockMvc;

/**
 * Ordem cronologica crescente em todas as listas da API (V5 + R__acervo_e_cronologia.sql).
 * Os testes leem o banco inteiro, entao continuam valendo quando novos verbetes forem acrescentados.
 */
@SpringBootTest
@AutoConfigureMockMvc
@TestPropertySource(properties = "spring.datasource.url=jdbc:h2:mem:teste-cronologia;MODE=PostgreSQL;DB_CLOSE_DELAY=-1")
class CronologiaTest {

    private static final List<String> PERIODOS = List.of("primordios", "fundacao", "expansao", "internet", "era-digital");

    @Autowired
    private MockMvc mvc;

    @Autowired
    private JdbcTemplate jdbc;

    @Autowired
    private ObjectMapper json;

    private JsonNode api(String caminho) throws Exception {
        String corpo = mvc.perform(get(caminho)).andExpect(status().isOk())
                .andReturn().getResponse().getContentAsString(StandardCharsets.UTF_8);
        return json.readTree(corpo);
    }

    private static List<String> slugs(JsonNode lista) {
        List<String> r = new ArrayList<>();
        lista.forEach(e -> r.add(e.path("slug").asText()));
        return r;
    }

    /** Chaves estritamente crescentes = ordem por ano, mes e dia numericos, com desempate pelo cadastro. */
    private static void emOrdem(JsonNode lista, String onde) {
        long anterior = Long.MIN_VALUE;
        for (JsonNode e : lista) {
            long chave = e.path("chaveCronologica").asLong();
            assertThat(chave).as(onde + ": " + e.path("slug").asText() + " fora da ordem").isGreaterThan(anterior);
            anterior = chave;
        }
    }

    @Test
    void linhaDoTempoPrincipalSegueOsCincoPeriodosEADataDentroDeCadaUm() throws Exception {
        JsonNode eventos = api("/api/eventos");
        emOrdem(eventos, "/api/eventos");
        int periodoAtual = 0;
        for (JsonNode e : eventos) {
            int p = PERIODOS.indexOf(e.path("periodoSlug").asText());
            assertThat(p).as("periodo de " + e.path("slug").asText()).isGreaterThanOrEqualTo(periodoAtual);
            periodoAtual = p;
        }
        assertThat(periodoAtual).isEqualTo(4);
    }

    @Test
    void cadaAnoCaiDentroDaFaixaDoSeuPeriodo() {
        Integer fora = jdbc.queryForObject("SELECT COUNT(*) FROM evento e JOIN periodo p ON p.id = e.periodo_id "
                + "WHERE (p.ano_inicio IS NOT NULL AND e.ano < p.ano_inicio) OR (p.ano_fim IS NOT NULL AND e.ano > p.ano_fim)",
                Integer.class);
        assertThat(fora).as("eventos com ano fora do periodo").isZero();
    }

    @Test
    void paginasDosCincoPeriodosEstaoEmOrdemCrescente() throws Exception {
        for (String periodo : PERIODOS) {
            JsonNode lista = api("/api/periodos/" + periodo + "/eventos");
            assertThat(lista.size()).as(periodo).isPositive();
            emOrdem(lista, periodo);
        }
    }

    @Test
    void anteriorEProximoAcompanhamALinhaDoTempoInteira() throws Exception {
        List<String> ordem = slugs(api("/api/eventos"));
        for (int i = 0; i < ordem.size(); i++) {
            JsonNode e = api("/api/eventos/" + ordem.get(i));
            assertThat(e.path("anterior").path("slug").asText(null)).as("anterior de " + ordem.get(i))
                    .isEqualTo(i > 0 ? ordem.get(i - 1) : null);
            assertThat(e.path("proximo").path("slug").asText(null)).as("proximo de " + ordem.get(i))
                    .isEqualTo(i < ordem.size() - 1 ? ordem.get(i + 1) : null);
            emOrdem(e.path("relacionados"), "relacionados de " + ordem.get(i));
        }
    }

    @Test
    void exposicoesEPercursosEstaoEmOrdemCronologica() throws Exception {
        JsonNode lista = api("/api/exposicoes");
        long anterior = Long.MIN_VALUE;
        for (JsonNode x : lista) {
            JsonNode eventos = api("/api/exposicoes/" + x.path("slug").asText()).path("eventos");
            emOrdem(eventos, "exposicao " + x.path("slug").asText());
            long primeiro = eventos.get(0).path("chaveCronologica").asLong();
            assertThat(primeiro).as("exposicao " + x.path("slug").asText()).isGreaterThanOrEqualTo(anterior);
            anterior = primeiro;
            assertThat(x.path("dataInicial").asText()).isEqualTo(eventos.get(0).path("dataExibicao").asText());
        }
    }

    @Test
    void personagensETecnologiasListamSeusEventosEmOrdem() throws Exception {
        for (JsonNode p : api("/api/personagens")) {
            emOrdem(api("/api/personagens/" + p.path("slug").asText()).path("eventos"), "personagem " + p.path("slug").asText());
        }
        for (JsonNode t : api("/api/tecnologias")) {
            emOrdem(api("/api/tecnologias/" + t.path("slug").asText()).path("eventos"), "tecnologia " + t.path("slug").asText());
        }
    }

    @Test
    void buscaOfereceOrdemCronologicaSemPerderAOrdemPorRelevancia() throws Exception {
        JsonNode cronologica = api("/api/busca?q=linux&ordem=cronologica").path("eventos");
        JsonNode relevancia = api("/api/busca?q=linux").path("eventos");
        emOrdem(cronologica, "busca cronologica");
        assertThat(slugs(cronologica)).containsExactlyInAnyOrderElementsOf(slugs(relevancia));
        // relevancia: quem tem o termo no titulo vem primeiro
        assertThat(relevancia.get(0).path("titulo").asText().toLowerCase()).contains("linux");
    }

    @Test
    void intervalosDatasAproximadasEDivergenciasFicamExplicitos() throws Exception {
        JsonNode plankalkul = api("/api/eventos/plankalkul-konrad-zuse");
        assertThat(plankalkul.path("dataExibicao").asText()).isEqualTo("1942–1945");
        assertThat(plankalkul.path("ano").asInt()).isEqualTo(1942);
        assertThat(plankalkul.path("anoFim").asInt()).isEqualTo(1945);
        assertThat(api("/api/eventos/tropix-sistema-operacional-do-nce-ufrj-para-pcs").path("anoFim").asInt()).isEqualTo(1999);
        JsonNode sod = api("/api/eventos/sod-sistema-operacional-da-cobra-para-o-cobra-530");
        assertThat(sod.path("dataAproximada").asBoolean()).isTrue();
        assertThat(sod.path("notaData").asText()).contains("aproximado");
        assertThat(api("/api/eventos/advpl-advanced-protheus-language").path("notaData").asText()).contains("1994").contains("1999");
        // data aproximada nunca recebe mes ou dia
        Integer aproximadasComMes = jdbc.queryForObject(
                "SELECT COUNT(*) FROM evento WHERE data_aproximada = TRUE AND (mes IS NOT NULL OR dia IS NOT NULL)", Integer.class);
        assertThat(aproximadasComMes).isZero();
        Integer intervaloInvertido = jdbc.queryForObject("SELECT COUNT(*) FROM evento WHERE ano_fim < ano", Integer.class);
        assertThat(intervaloInvertido).isZero();
    }

    @Test
    void verbetesNovosDaTotvsEntramNoLugarCertoDaLinhaDoTempo() throws Exception {
        List<String> ordem = slugs(api("/api/eventos"));
        Map<String, Integer> pos = new java.util.HashMap<>();
        for (int i = 0; i < ordem.size(); i++) {
            pos.put(ordem.get(i), i);
        }
        assertThat(pos.get("fundacao-da-microsiga-futura-totvs")).isLessThan(pos.get("do-siga-advanced-ao-erp-protheus"));
        assertThat(pos.get("do-siga-advanced-ao-erp-protheus")).isLessThan(pos.get("world-wide-web")); // 1991 (so o ano) antes de 06/08/1991
        assertThat(pos.get("advpl-advanced-protheus-language")).isLessThan(pos.get("tl-plus-plus-tlpp-a-evolucao-do-advpl"));
        assertThat(pos.get("tl-plus-plus-tlpp-a-evolucao-do-advpl")).isLessThan(pos.get("pix"));
        JsonNode protheus = api("/api/eventos/do-siga-advanced-ao-erp-protheus");
        assertThat(protheus.path("periodoSlug").asText()).isEqualTo("internet");
        assertThat(api("/api/eventos/fundacao-da-microsiga-futura-totvs").path("periodoSlug").asText()).isEqualTo("expansao");
        assertThat(api("/api/eventos/tl-plus-plus-tlpp-a-evolucao-do-advpl").path("periodoSlug").asText()).isEqualTo("era-digital");
    }
}
