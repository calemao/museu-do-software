package br.com.museudosoftware.controlador;

import static org.hamcrest.Matchers.containsString;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.context.TestPropertySource;
import org.springframework.test.web.servlet.MockMvc;

/** A documentacao da API precisa abrir nos dois enderecos: a pagina escura e a interface original. */
@SpringBootTest
@AutoConfigureMockMvc
@TestPropertySource(properties = "spring.datasource.url=jdbc:h2:mem:teste-docs;MODE=PostgreSQL;DB_CLOSE_DELAY=-1")
class DocumentacaoTest {

    @Autowired
    private MockMvc mvc;

    @Test
    void paginaEscuraAbreEmSwaggerUiHtml() throws Exception {
        mvc.perform(get("/swagger-ui.html"))
                .andExpect(status().isOk())
                .andExpect(content().contentTypeCompatibleWith(MediaType.TEXT_HTML))
                .andExpect(content().string(containsString("/v3/api-docs")));
    }

    @Test
    void arquivosDoSwaggerUiEDescricaoOpenApiRespondem() throws Exception {
        mvc.perform(get("/swagger-ui/swagger-ui-bundle.js")).andExpect(status().isOk());
        mvc.perform(get("/swagger-ui/swagger-ui.css")).andExpect(status().isOk());
        mvc.perform(get("/v3/api-docs"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.paths['/api/eventos']").exists());
    }

    @Test
    void interfaceOriginalContinuaEmSwaggerClaro() throws Exception {
        mvc.perform(get("/swagger-claro")).andExpect(status().is3xxRedirection());
    }
}
