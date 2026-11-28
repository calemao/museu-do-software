package br.com.museudosoftware.servico;

import br.com.museudosoftware.dominio.Evento;

import br.com.museudosoftware.dto.Dtos.BuscaDto;
import br.com.museudosoftware.dto.Dtos.EixoDto;
import br.com.museudosoftware.dto.Dtos.EventoDetalheDto;
import br.com.museudosoftware.dto.Dtos.EventoResumoDto;
import br.com.museudosoftware.dto.Dtos.ExposicaoDetalheDto;
import br.com.museudosoftware.dto.Dtos.ExposicaoResumoDto;
import br.com.museudosoftware.dto.Dtos.FonteDto;
import br.com.museudosoftware.dto.Dtos.PeriodoDto;
import br.com.museudosoftware.dto.Dtos.PersonagemDetalheDto;
import br.com.museudosoftware.dto.Dtos.PersonagemResumoDto;
import br.com.museudosoftware.dto.Dtos.TecnologiaDetalheDto;
import br.com.museudosoftware.dto.Dtos.TecnologiaResumoDto;
import br.com.museudosoftware.repositorio.EixoRepository;
import br.com.museudosoftware.repositorio.EventoRepository;
import br.com.museudosoftware.repositorio.ExposicaoRepository;
import br.com.museudosoftware.repositorio.FonteRepository;
import br.com.museudosoftware.repositorio.PeriodoRepository;
import br.com.museudosoftware.repositorio.PersonagemRepository;
import br.com.museudosoftware.repositorio.TecnologiaRepository;
import java.util.List;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional(readOnly = true)
public class CatalogoService {

    private static final int TAMANHO_MINIMO_BUSCA = 2;

    private final EixoRepository eixos;
    private final PeriodoRepository periodos;
    private final EventoRepository eventos;
    private final PersonagemRepository personagens;
    private final TecnologiaRepository tecnologias;
    private final ExposicaoRepository exposicoes;
    private final FonteRepository fontes;

    public CatalogoService(EixoRepository eixos, PeriodoRepository periodos, EventoRepository eventos,
                           PersonagemRepository personagens, TecnologiaRepository tecnologias,
                           ExposicaoRepository exposicoes, FonteRepository fontes) {
        this.eixos = eixos;
        this.periodos = periodos;
        this.eventos = eventos;
        this.personagens = personagens;
        this.tecnologias = tecnologias;
        this.exposicoes = exposicoes;
        this.fontes = fontes;
    }

    public List<EixoDto> listarEixos() {
        return eixos.findAll(Sort.by("nome")).stream().map(EixoDto::de).toList();
    }

    public List<PeriodoDto> listarPeriodos() {
        return periodos.findAllByOrderByOrdemAsc().stream().map(PeriodoDto::de).toList();
    }

    public List<EventoResumoDto> listarEventosDoPeriodo(String periodoSlug) {
        periodos.findBySlug(periodoSlug)
                .orElseThrow(() -> new RecursoNaoEncontradoException("Periodo nao encontrado: " + periodoSlug));
        return eventos.findByPeriodoSlugOrderByAnoAscIdAsc(periodoSlug).stream()
                .map(EventoResumoDto::de).toList();
    }

    public List<EventoResumoDto> filtrarEventos(Boolean brasil, String eixoSlug) {
        return eventos.findAllByOrderByAnoAscIdAsc().stream()
                .filter(e -> brasil == null || e.isBrasil() == brasil)
                .filter(e -> eixoSlug == null || eixoSlug.isBlank() || e.getEixo().getSlug().equals(eixoSlug))
                .map(EventoResumoDto::de).toList();
    }

    public EventoDetalheDto buscarEvento(String slug) {
        return eventos.findBySlug(slug)
                .map(EventoDetalheDto::de)
                .orElseThrow(() -> new RecursoNaoEncontradoException("Evento nao encontrado: " + slug));
    }

    public List<PersonagemResumoDto> listarPersonagens() {
        return personagens.findAllByOrderByNomeAsc().stream().map(PersonagemResumoDto::de).toList();
    }

    public PersonagemDetalheDto buscarPersonagem(String slug) {
        return personagens.findBySlug(slug)
                .map(PersonagemDetalheDto::de)
                .orElseThrow(() -> new RecursoNaoEncontradoException("Personagem nao encontrado: " + slug));
    }

    public List<TecnologiaResumoDto> listarTecnologias() {
        return tecnologias.findAllByOrderByNomeAsc().stream().map(TecnologiaResumoDto::de).toList();
    }

    public TecnologiaDetalheDto buscarTecnologia(String slug) {
        return tecnologias.findBySlug(slug)
                .map(TecnologiaDetalheDto::de)
                .orElseThrow(() -> new RecursoNaoEncontradoException("Tecnologia nao encontrada: " + slug));
    }

    public List<ExposicaoResumoDto> listarExposicoes() {
        return exposicoes.findAllByOrderByOrdemAsc().stream().map(ExposicaoResumoDto::de).toList();
    }

    public ExposicaoDetalheDto buscarExposicao(String slug) {
        return exposicoes.findBySlug(slug)
                .map(ExposicaoDetalheDto::de)
                .orElseThrow(() -> new RecursoNaoEncontradoException("Exposicao nao encontrada: " + slug));
    }

    public List<FonteDto> listarFontes() {
        return fontes.findAllByOrderByTituloAsc().stream().map(FonteDto::de).toList();
    }

    public BuscaDto buscar(String termo) {
        if (termo == null || termo.trim().length() < TAMANHO_MINIMO_BUSCA) {
            throw new RequisicaoInvalidaException(
                    "O termo de busca precisa ter ao menos " + TAMANHO_MINIMO_BUSCA + " caracteres");
        }
        String alvo = Texto.normalizar(termo.trim());
        // primeiro os eventos que tem o termo no titulo ou no resumo; depois os que so o citam no texto ampliado
        List<Evento> todos = eventos.findAllByOrderByAnoAscIdAsc();
        List<Evento> noResumo = todos.stream()
                .filter(e -> Texto.contem(e.getTitulo(), alvo) || Texto.contem(e.getResumo(), alvo))
                .toList();
        List<Evento> noTexto = todos.stream()
                .filter(e -> !noResumo.contains(e) && Texto.contem(Texto.semMarcacao(e.getTexto()), alvo))
                .toList();
        List<EventoResumoDto> achadosEventos = java.util.stream.Stream.concat(noResumo.stream(), noTexto.stream())
                .map(EventoResumoDto::de).toList();
        List<PersonagemResumoDto> achadosPersonagens = personagens.findAllByOrderByNomeAsc().stream()
                .filter(p -> Texto.contem(p.getNome(), alvo))
                .map(PersonagemResumoDto::de).toList();
        List<TecnologiaResumoDto> achadasTecnologias = tecnologias.findAllByOrderByNomeAsc().stream()
                .filter(t -> Texto.contem(t.getNome(), alvo))
                .map(TecnologiaResumoDto::de).toList();
        return new BuscaDto(termo.trim(), achadosEventos, achadosPersonagens, achadasTecnologias);
    }
}
