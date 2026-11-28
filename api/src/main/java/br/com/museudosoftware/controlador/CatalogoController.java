package br.com.museudosoftware.controlador;

import br.com.museudosoftware.dto.Dtos.BuscaDto;
import br.com.museudosoftware.dto.Dtos.EixoDto;
import br.com.museudosoftware.dto.Dtos.ExposicaoDetalheDto;
import br.com.museudosoftware.dto.Dtos.ExposicaoResumoDto;
import br.com.museudosoftware.dto.Dtos.FonteDto;
import br.com.museudosoftware.dto.Dtos.PersonagemDetalheDto;
import br.com.museudosoftware.dto.Dtos.PersonagemResumoDto;
import br.com.museudosoftware.dto.Dtos.TecnologiaDetalheDto;
import br.com.museudosoftware.dto.Dtos.TecnologiaResumoDto;
import br.com.museudosoftware.dto.Dtos.EventoDetalheDto;
import br.com.museudosoftware.dto.Dtos.EventoResumoDto;
import br.com.museudosoftware.dto.Dtos.PeriodoDto;
import br.com.museudosoftware.servico.CatalogoService;
import br.com.museudosoftware.servico.OrdemBusca;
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

    @GetMapping("/personagens")
    public List<PersonagemResumoDto> personagens() {
        return catalogo.listarPersonagens();
    }

    @GetMapping("/personagens/{slug}")
    public PersonagemDetalheDto personagem(@PathVariable String slug) {
        return catalogo.buscarPersonagem(slug);
    }

    @GetMapping("/tecnologias")
    public List<TecnologiaResumoDto> tecnologias() {
        return catalogo.listarTecnologias();
    }

    @GetMapping("/tecnologias/{slug}")
    public TecnologiaDetalheDto tecnologia(@PathVariable String slug) {
        return catalogo.buscarTecnologia(slug);
    }

    @GetMapping("/exposicoes")
    public List<ExposicaoResumoDto> exposicoes() {
        return catalogo.listarExposicoes();
    }

    @GetMapping("/exposicoes/{slug}")
    public ExposicaoDetalheDto exposicao(@PathVariable String slug) {
        return catalogo.buscarExposicao(slug);
    }

    @GetMapping("/fontes")
    public List<FonteDto> fontes() {
        return catalogo.listarFontes();
    }

    @GetMapping("/busca")
    public BuscaDto busca(@RequestParam String q,
                          @RequestParam(defaultValue = "relevancia") String ordem) {
        return catalogo.buscar(q, "cronologica".equalsIgnoreCase(ordem) ? OrdemBusca.CRONOLOGICA : OrdemBusca.RELEVANCIA);
    }
}
