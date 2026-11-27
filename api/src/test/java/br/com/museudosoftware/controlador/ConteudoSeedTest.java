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
        mvc.perform(get("/api/eventos")).andExpect(status().isOk()).andExpect(jsonPath("$", hasSize(68)));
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
