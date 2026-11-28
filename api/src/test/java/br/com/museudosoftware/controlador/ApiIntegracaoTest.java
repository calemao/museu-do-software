package br.com.museudosoftware.controlador;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;

@SpringBootTest(properties = "spring.datasource.url=jdbc:h2:mem:teste;MODE=PostgreSQL;DB_CLOSE_DELAY=-1")
@AutoConfigureMockMvc
class ApiIntegracaoTest {

    @Autowired
    private MockMvc mvc;

    @Test
    void sobeOContextoEListaPeriodos() throws Exception {
        mvc.perform(get("/api/periodos"))
                .andExpect(status().isOk());
    }

    @Test
    void criaSessaoERegistraInteracao() throws Exception {
        String resposta = mvc.perform(post("/api/sessoes")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"dispositivo\":\"teste\"}"))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.id").exists())
                .andReturn().getResponse().getContentAsString();
        String sessaoId = resposta.replaceAll(".*\"id\":\"([^\"]+)\".*", "$1");

        mvc.perform(post("/api/interacoes")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"sessaoId\":\"" + sessaoId + "\",\"tipoEvento\":\"ABRIR_TELA\",\"tela\":\"inicio\"}"))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.ocorridoEm").exists());

        mvc.perform(get("/api/estatisticas"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.totalInteracoes").value(1));
    }

    @Test
    void retorna404ParaInteracaoDeSessaoInexistente() throws Exception {
        mvc.perform(post("/api/interacoes")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"sessaoId\":\"sessao-que-nao-existe\",\"tipoEvento\":\"ABRIR_TELA\",\"tela\":\"inicio\"}"))
                .andExpect(status().isNotFound());
    }

    @Test
    void rejeitaInteracaoInvalida() throws Exception {
        mvc.perform(post("/api/interacoes")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"tela\":\"inicio\"}"))
                .andExpect(status().isBadRequest());
    }

    @Test
    void retorna404ParaEventoInexistente() throws Exception {
        mvc.perform(get("/api/eventos/nao-existe"))
                .andExpect(status().isNotFound());
    }

    @Test
    void listasDeConteudoRespondem200() throws Exception {
        for (String rota : new String[] {"/api/eixos", "/api/personagens", "/api/tecnologias",
                "/api/exposicoes", "/api/fontes", "/api/eventos", "/api/eventos?brasil=true"}) {
            mvc.perform(get(rota)).andExpect(status().isOk());
        }
    }

    @Test
    void buscaExigeTermoComDoisCaracteres() throws Exception {
        mvc.perform(get("/api/busca").param("q", "a")).andExpect(status().isBadRequest());
        mvc.perform(get("/api/busca")).andExpect(status().isBadRequest());
        mvc.perform(get("/api/busca").param("q", "cobol")).andExpect(status().isOk());
    }

    @Test
    void retorna404ParaPersonagemTecnologiaEExposicaoInexistentes() throws Exception {
        mvc.perform(get("/api/personagens/nao-existe")).andExpect(status().isNotFound());
        mvc.perform(get("/api/tecnologias/nao-existe")).andExpect(status().isNotFound());
        mvc.perform(get("/api/exposicoes/nao-existe")).andExpect(status().isNotFound());
        mvc.perform(get("/api/periodos/nao-existe/eventos")).andExpect(status().isNotFound());
    }
}
