package br.com.museudosoftware.controlador;

import br.com.museudosoftware.dto.Dtos.EixoDto;
import br.com.museudosoftware.dto.Dtos.EventoDetalheDto;
import br.com.museudosoftware.dto.Dtos.EventoResumoDto;
import br.com.museudosoftware.dto.Dtos.PeriodoDto;
import br.com.museudosoftware.servico.CatalogoService;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api")
public class CatalogoController {

    private final CatalogoService catalogo;

    public CatalogoController(CatalogoService catalogo) {
        this.catalogo = catalogo;
    }

    @GetMapping("/eixos")
    public List<EixoDto> eixos() {
        return catalogo.listarEixos();
    }

    @GetMapping("/periodos")
    public List<PeriodoDto> periodos() {
        return catalogo.listarPeriodos();
    }

    @GetMapping("/periodos/{slug}/eventos")
    public List<EventoResumoDto> eventosDoPeriodo(@PathVariable String slug) {
        return catalogo.listarEventosDoPeriodo(slug);
    }

    @GetMapping("/eventos")
    public List<EventoResumoDto> eventos(@RequestParam(required = false) Boolean brasil,
                                         @RequestParam(required = false) String eixo) {
        return catalogo.filtrarEventos(brasil, eixo);
    }

    @GetMapping("/eventos/{slug}")
    public EventoDetalheDto evento(@PathVariable String slug) {
        return catalogo.buscarEvento(slug);
    }
}
