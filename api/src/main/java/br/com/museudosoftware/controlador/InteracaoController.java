package br.com.museudosoftware.controlador;

import br.com.museudosoftware.dto.Dtos.EstatisticasDto;
import br.com.museudosoftware.dto.Dtos.InteracaoRequest;
import br.com.museudosoftware.dto.Dtos.InteracaoResponse;
import br.com.museudosoftware.dto.Dtos.SessaoRequest;
import br.com.museudosoftware.dto.Dtos.SessaoResponse;
import br.com.museudosoftware.servico.InteracaoService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api")
public class InteracaoController {

    private final InteracaoService servico;

    public InteracaoController(InteracaoService servico) {
        this.servico = servico;
    }

    @PostMapping("/sessoes")
    @ResponseStatus(HttpStatus.CREATED)
    public SessaoResponse iniciarSessao(@RequestBody(required = false) @Valid SessaoRequest pedido) {
        return servico.iniciarSessao(pedido);
    }

    @PostMapping("/interacoes")
    @ResponseStatus(HttpStatus.CREATED)
    public InteracaoResponse registrar(@RequestBody @Valid InteracaoRequest pedido) {
        return servico.registrar(pedido);
    }

    @GetMapping("/estatisticas")
    public EstatisticasDto estatisticas() {
        return servico.estatisticas();
    }
}
