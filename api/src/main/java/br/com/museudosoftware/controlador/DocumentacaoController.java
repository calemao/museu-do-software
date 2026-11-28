package br.com.museudosoftware.controlador;

import io.swagger.v3.oas.annotations.Hidden;
import org.springframework.core.io.ClassPathResource;
import org.springframework.core.io.Resource;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Entrega a pagina escura da documentacao (static/swagger-ui.html).
 * O springdoc registra um tratador de arquivos para "/swagger-ui*&#47;**", que tambem casa com
 * "/swagger-ui.html" e procura o arquivo dentro do webjar do Swagger UI (onde ele nao existe),
 * respondendo 404. Um controlador tem prioridade sobre os tratadores de arquivos, por isso
 * a pagina e servida aqui. A interface original continua em /swagger-claro.
 */
@Hidden
@RestController
public class DocumentacaoController {

    private static final Resource PAGINA = new ClassPathResource("static/swagger-ui.html");

    @GetMapping(value = "/swagger-ui.html", produces = MediaType.TEXT_HTML_VALUE)
    public ResponseEntity<Resource> paginaDaDocumentacao() {
        return ResponseEntity.ok().contentType(MediaType.TEXT_HTML).body(PAGINA);
    }
}
