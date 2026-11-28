package br.com.museudosoftware.controlador;

import static org.hamcrest.Matchers.hasItem;
import static org.hamcrest.Matchers.hasSize;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.TestPropertySource;
import org.springframework.test.web.servlet.MockMvc;

/** Confere que o conteudo carregado pela migracao V3 (gerada da planilha) esta acessivel pela API. */
@SpringBootTest
@AutoConfigureMockMvc
@TestPropertySource(properties = "spring.datasource.url=jdbc:h2:mem:teste-seed;MODE=PostgreSQL;DB_CLOSE_DELAY=-1")
class ConteudoSeedTest {

    @Autowired
    private MockMvc mvc;

    @Test
    void carregaOsCincoPeriodosEOsEventosDaPlanilha() throws Exception {
        mvc.perform(get("/api/periodos")).andExpect(status().isOk()).andExpect(jsonPath("$", hasSize(5)));
        mvc.perform(get("/api/eventos")).andExpect(status().isOk()).andExpect(jsonPath("$", hasSize(71)));
    }

    @Test
    void eventoTemFontesPersonagensTecnologiasERelacionados() throws Exception {
        mvc.perform(get("/api/eventos/unix"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.fontes").isNotEmpty())
                .andExpect(jsonPath("$.personagens[*].slug", hasItem("dennis-ritchie")))
                .andExpect(jsonPath("$.tecnologias[*].slug", hasItem("unix")))
                .andExpect(jsonPath("$.relacionados[*].slug", hasItem("linguagem-c")));
    }

    @Test
    void verbeteAmpliadoTemTextoImagensComCreditoEFontesExtras() throws Exception {
        mvc.perform(get("/api/eventos/note-g-de-ada-lovelace"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.texto").value(org.hamcrest.Matchers.containsString("## O que é a Nota G")))
                .andExpect(jsonPath("$.midias", hasSize(3)))
                .andExpect(jsonPath("$.midias[0].licenca").value("Domínio público"))
                .andExpect(jsonPath("$.midias[0].provisoria").value(false))
                .andExpect(jsonPath("$.fontes[*].url", hasItem("https://twobithistory.org/2018/08/18/ada-lovelace-note-g.html")));
        // a foto sem credito do gov.br foi trocada pela da Comunicacao Poli/USP (politica de uso do Jornal da USP)
        mvc.perform(get("/api/eventos/patinho-feio"))
                .andExpect(jsonPath("$.midias[0].provisoria").value(false))
                .andExpect(jsonPath("$.midias[0].credito").value(org.hamcrest.Matchers.containsString("Poli/USP")));
        // imagens do Wikimedia Commons apontam para o arquivo ou miniatura direta, nunca para Special:FilePath
        mvc.perform(get("/api/eventos/urna-eletronica-brasileira"))
                .andExpect(jsonPath("$.midias", hasSize(2)))
                .andExpect(jsonPath("$.midias[0].provisoria").value(false))
                .andExpect(jsonPath("$.midias[0].url").value(org.hamcrest.Matchers.startsWith("https://thumb.wikimedia.org/")));
    }

    @Test
    void exposicaoMantemAOrdemDosEventos() throws Exception {
        mvc.perform(get("/api/exposicoes/da-ideia-ao-algoritmo"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.eventos", hasSize(4)))
                .andExpect(jsonPath("$.eventos[0].slug").value("note-g-de-ada-lovelace"));
    }

    @Test
    void buscaEncontraSemDependerDeAcentos() throws Exception {
        mvc.perform(get("/api/busca").param("q", "plankalkul"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.eventos[*].slug", hasItem("plankalkul-konrad-zuse")));
    }
}
