package br.com.museudosoftware.controlador;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.hasItem;
import static org.hamcrest.Matchers.hasSize;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.util.List;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.TestPropertySource;
import org.springframework.test.web.servlet.MockMvc;

/**
 * Confere os verbetes ampliados carregados pela migracao repetivel R__textos_e_midias.sql:
 * textos, imagens com credito, fontes extras, links internos e blocos interativos.
 */
@SpringBootTest
@AutoConfigureMockMvc
@TestPropertySource(properties = "spring.datasource.url=jdbc:h2:mem:teste-verbetes;MODE=PostgreSQL;DB_CLOSE_DELAY=-1")
class VerbetesAmpliadosTest {

    private static final Pattern LINK_INTERNO = Pattern.compile("\\]\\(/evento/([a-z0-9-]+)\\)");
    private static final Pattern IMAGEM = Pattern.compile("\\[\\[imagem (\\d+)\\]\\]");
    private static final Pattern INTERATIVO = Pattern.compile("\\[\\[interativo ([a-z0-9-]+)\\]\\]");
    /** Os nomes registrados em app/src/app/shared/texto-rico.ts e diagramas.ts (o gerador confere o mesmo). */
    private static final Set<String> INTERATIVOS = Set.of(
            "maquina-turing", "programa-armazenado", "camadas-gnu-linux", "jvm", "fluxo-pix", "fluxo-llm",
            "cpf-digitos", "recursao", "atencao", "compilacao", "otan-temas", "linhagem-unix", "camadas-so",
            "atividades-informatica", "leis-software", "erp-modulos", "despesa-publica", "dns-br", "rede-1991",
            "cadeia-acesso", "cgi-composicao", "loja-virtual", "catalogo-busca", "portal-1996", "irpf-internet",
            "lattes-base", "valores-ageis", "cadeia-certificados", "str-liquidacao", "loja-apps", "container-vm",
            "banco-app", "marco-civil", "lgpd-bases", "gov-br-login", "open-finance", "llm-treinamento",
            "totvs-linhagem", "protheus-arquitetura", "advpl-ciclo", "advpl-tlpp", "advpl-c-java");

    @Autowired
    private MockMvc mvc;

    @Autowired
    private JdbcTemplate jdbc;

    @Autowired
    private ObjectMapper json;

    private JsonNode evento(String slug) throws Exception {
        String corpo = mvc.perform(get("/api/eventos/" + slug))
                .andExpect(status().isOk())
                .andReturn().getResponse().getContentAsString(java.nio.charset.StandardCharsets.UTF_8);
        return json.readTree(corpo);
    }

    @Test
    void todosOsVerbetesTemTextoAmpliadoEFontes() {
        Integer comTexto = jdbc.queryForObject("SELECT COUNT(*) FROM evento WHERE texto IS NOT NULL", Integer.class);
        assertThat(comTexto).isEqualTo(71);
        Integer semFonteDoTexto = jdbc.queryForObject(
                "SELECT COUNT(*) FROM evento e WHERE NOT EXISTS (SELECT 1 FROM evento_fonte ef JOIN fonte f ON f.id = ef.fonte_id "
                        + "WHERE ef.evento_id = e.id AND f.origem = 'texto')", Integer.class);
        assertThat(semFonteDoTexto).as("verbetes sem fonte do texto ampliado").isZero();
    }

    @Test
    void todoVerbeteTemImagemOuRecursoVisual() {
        List<String> semImagem = jdbc.queryForList(
                "SELECT slug FROM evento e WHERE NOT EXISTS (SELECT 1 FROM midia m WHERE m.evento_id = e.id)", String.class);
        for (String slug : semImagem) {
            String texto = jdbc.queryForObject("SELECT texto FROM evento WHERE slug = ?", String.class, slug);
            assertThat(INTERATIVO.matcher(texto).find()).as(slug + " sem imagem precisa de um recurso visual").isTrue();
        }
    }

    @Test
    void lotesBeCTemTextoFontesEImagensEsperadas() throws Exception {
        record Esperado(String slug, String trecho, int imagens) { }
        List<Esperado> esperados = List.of(
                new Esperado("projeto-gnu", "[[interativo camadas-gnu-linux]]", 1),
                new Esperado("linux", "Kernel, não sistema completo", 2),
                new Esperado("java", "[[interativo jvm]]", 1),
                new Esperado("pix", "[[interativo fluxo-pix]]", 1),
                new Esperado("lancamento-do-chatgpt", "[[interativo fluxo-llm]]", 1));
        for (Esperado e : esperados) {
            JsonNode no = evento(e.slug());
            assertThat(no.path("texto").asText()).as(e.slug()).contains(e.trecho());
            assertThat(no.path("midias").size()).as(e.slug() + " imagens").isEqualTo(e.imagens());
            assertThat(no.path("fontes").size()).as(e.slug() + " fontes").isGreaterThanOrEqualTo(4);
            for (JsonNode m : no.path("midias")) {
                assertThat(m.path("credito").asText()).as(e.slug() + " credito").isNotBlank();
                assertThat(m.path("licenca").asText()).as(e.slug() + " licenca").isNotBlank();
                assertThat(m.path("fonteUrl").asText()).as(e.slug() + " origem").startsWith("https://");
                assertThat(m.path("textoAlternativo").asText()).as(e.slug() + " alt").isNotBlank();
            }
        }
    }

    @Test
    void textosDistinguemConceitosQueCostumamSerConfundidos() throws Exception {
        assertThat(evento("projeto-gnu").path("texto").asText()).contains("kernel").contains("GPL");
        assertThat(evento("linux").path("texto").asText()).contains("**kernel**").contains("**distribuição**");
        assertThat(evento("pix").path("texto").asText()).contains("**infraestrutura**").contains("Banco Central");
        assertThat(evento("lancamento-do-chatgpt").path("texto").asText())
                .contains("o ChatGPT não é \"a IA\"").contains("**produto de software**");
    }

    @Test
    void imagemProvisoriaFicaMarcadaEComSituacaoNaLicenca() throws Exception {
        // licencas conferidas em 28/11/2026: as tres provisorias anteriores foram regularizadas ou substituidas
        JsonNode linux = evento("linux");
        assertThat(linux.path("midias").get(0).path("provisoria").asBoolean()).isFalse();
        assertThat(evento("patinho-feio").path("midias").get(0).path("provisoria").asBoolean()).isFalse();
        // provisoria = TRUE: material protegido em uso academico ou licenca ainda nao conferida
        List<String> licencas = jdbc.queryForList("SELECT licenca FROM midia WHERE provisoria = TRUE", String.class);
        assertThat(licencas).isEmpty();
        // regra para o futuro: material sem licenca nao pode estar marcado como liberado
        Integer protegidoComoLiberado = jdbc.queryForObject(
                "SELECT COUNT(*) FROM midia WHERE provisoria = FALSE AND (LOWER(licenca) LIKE '%provisório%' OR LOWER(licenca) LIKE '%não conferido%')",
                Integer.class);
        assertThat(protegidoComoLiberado).isZero();
        // a captura protegida da TDN saiu da exibicao
        Integer tdn = jdbc.queryForObject("SELECT COUNT(*) FROM midia WHERE url LIKE '%tdn.totvs%'", Integer.class);
        assertThat(tdn).isZero();
        Integer semCredito = jdbc.queryForObject(
                "SELECT COUNT(*) FROM midia WHERE credito IS NULL OR licenca IS NULL OR fonte_url IS NULL OR texto_alternativo IS NULL",
                Integer.class);
        assertThat(semCredito).isZero();
    }

    @Test
    void linksImagensEInterativosDosTextosApontamParaAlgoQueExiste() throws Exception {
        List<String> slugs = jdbc.queryForList("SELECT slug FROM evento WHERE texto IS NOT NULL", String.class);
        for (String slug : slugs) {
            JsonNode no = evento(slug);
            String texto = no.path("texto").asText();
            Matcher link = LINK_INTERNO.matcher(texto);
            while (link.find()) {
                mvc.perform(get("/api/eventos/" + link.group(1))).andExpect(status().isOk());
            }
            Matcher imagem = IMAGEM.matcher(texto);
            while (imagem.find()) {
                assertThat(Integer.parseInt(imagem.group(1))).as(slug + " " + imagem.group())
                        .isBetween(1, no.path("midias").size());
            }
            Matcher interativo = INTERATIVO.matcher(texto);
            while (interativo.find()) {
                assertThat(INTERATIVOS).as(slug).contains(interativo.group(1));
            }
        }
    }

    @Test
    void imagensSaemNaOrdemDaPlanilha() throws Exception {
        JsonNode midias = evento("linux").path("midias");
        assertThat(midias.get(0).path("legenda").asText()).contains("Torvalds");
        assertThat(midias.get(1).path("legenda").asText()).contains("Tux");
    }

    @Test
    void buscaEncontraOsNovosVerbetesPeloTituloEPeloTextoAmpliado() throws Exception {
        mvc.perform(get("/api/busca").param("q", "pix"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.eventos[*].slug", hasItem("pix")));
        // "bytecode" so aparece no texto ampliado do Java, nao no titulo nem no resumo
        mvc.perform(get("/api/busca").param("q", "bytecode"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.eventos[*].slug", hasItem("java")));
        // marcacoes como [[imagem 1]] nao contam como conteudo
        mvc.perform(get("/api/busca").param("q", "interativo"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.eventos", hasSize(0)));
    }

    @Test
    void verbetesQueEstavamSemImagemGanharamImagensComLicenca() throws Exception {
        record Esperado(String slug, int imagens) { }
        List<Esperado> esperados = List.of(
                new Esperado("advpl-advanced-protheus-language", 1),
                new Esperado("tl-plus-plus-tlpp-a-evolucao-do-advpl", 2),
                new Esperado("marco-civil-da-internet-lei-12-965", 2),
                new Esperado("booknet-primeira-loja-virtual-brasileira", 1),
                new Esperado("maritalk-e-sabia-maritaca-ai", 1),
                new Esperado("amazonia-ia-widelabs", 1),
                new Esperado("fusp-compilador-fortran-de-valdemar-setzer-na-usp", 2),
                new Esperado("sox-sistema-operacional-da-cobra-compativel-com-unix", 1),
                new Esperado("fundacao-da-abes", 1));
        for (Esperado e : esperados) {
            JsonNode no = evento(e.slug());
            assertThat(no.path("midias").size()).as(e.slug() + " imagens").isEqualTo(e.imagens());
            for (int i = 1; i <= e.imagens(); i++) {
                assertThat(no.path("texto").asText()).as(e.slug() + " posiciona a imagem " + i).contains("[[imagem " + i + "]]");
            }
            for (JsonNode m : no.path("midias")) {
                assertThat(m.path("provisoria").asBoolean()).as(e.slug()).isFalse();
                assertThat(m.path("licenca").asText()).as(e.slug()).isNotBlank();
            }
        }
        Integer total = jdbc.queryForObject("SELECT COUNT(*) FROM midia", Integer.class);
        assertThat(total).isEqualTo(84);
    }

    @Test
    void amazoniaIaTemDataDeLancamentoCorrigida() throws Exception {
        mvc.perform(get("/api/eventos/amazonia-ia-widelabs"))
                .andExpect(jsonPath("$.ano").value(2024))
                .andExpect(jsonPath("$.dataExibicao").value("08/2024"))
                .andExpect(jsonPath("$.texto").value(containsString("30 de julho de 2024")));
        assertThat(evento("fundacao-da-microsiga-futura-totvs").path("texto").asText())
                .contains("19 de setembro de 1974").contains("1969 ou 1974?");
    }

    @Test
    void verbeteDoPixTemFotoDoBancoCentralEFontesOficiais() throws Exception {
        mvc.perform(get("/api/eventos/pix"))
                .andExpect(jsonPath("$.midias", hasSize(1)))
                .andExpect(jsonPath("$.midias[0].licenca").value("CC BY 2.0"))
                .andExpect(jsonPath("$.fontes[*].url", hasItem(containsString("bcb.gov.br"))));
    }

    @Test
    void exposicaoBrasileiraLigaEmpresaProdutoELinguagens() throws Exception {
        mvc.perform(get("/api/exposicoes/software-de-gestao-brasileiro"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.eventos[*].slug").value(org.hamcrest.Matchers.contains(
                        "fundacao-da-microsiga-futura-totvs", "do-siga-advanced-ao-erp-protheus",
                        "advpl-advanced-protheus-language", "tl-plus-plus-tlpp-a-evolucao-do-advpl")));
        JsonNode protheus = evento("do-siga-advanced-ao-erp-protheus");
        assertThat(protheus.path("relacionados").findValuesAsText("slug"))
                .contains("fundacao-da-microsiga-futura-totvs", "advpl-advanced-protheus-language", "lgpd-lei-13-709");
        // ADVPL e TL++ sao linguagens diferentes, cada uma com pagina, tecnologia e codigo proprios
        assertThat(evento("advpl-advanced-protheus-language").path("texto").asText())
                .contains("1994").contains("sete anos").contains("```advpl");
        assertThat(evento("tl-plus-plus-tlpp-a-evolucao-do-advpl").path("texto").asText())
                .contains("não são a mesma coisa").contains("```tlpp");
        assertThat(evento("fundacao-da-microsiga-futura-totvs").path("texto").asText()).contains("SIGA, Microsiga e TOTVS");
        mvc.perform(get("/api/tecnologias/tlpp")).andExpect(status().isOk())
                .andExpect(jsonPath("$.eventos[0].slug").value("tl-plus-plus-tlpp-a-evolucao-do-advpl"));
        mvc.perform(get("/api/personagens/totvs")).andExpect(status().isOk())
                .andExpect(jsonPath("$.eventos", hasSize(4)));
        mvc.perform(get("/api/busca").param("q", "advpl"))
                .andExpect(jsonPath("$.eventos[*].slug", hasItem("advpl-advanced-protheus-language")))
                .andExpect(jsonPath("$.eventos[*].slug", hasItem("tl-plus-plus-tlpp-a-evolucao-do-advpl")));
    }
}
