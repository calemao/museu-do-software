package br.com.museudosoftware.servico;

import br.com.museudosoftware.dominio.Evento;
import br.com.museudosoftware.dominio.Exposicao;

import br.com.museudosoftware.dto.Ordem;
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
import java.util.HashSet;
import java.util.List;
import java.util.Set;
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
        return EventoResumoDto.emOrdem(eventos.findByPeriodoSlug(periodoSlug));
    }

    public List<EventoResumoDto> filtrarEventos(Boolean brasil, String eixoSlug) {
        return emOrdem().stream()
                .filter(e -> brasil == null || e.isBrasil() == brasil)
                .filter(e -> eixoSlug == null || eixoSlug.isBlank() || e.getEixo().getSlug().equals(eixoSlug))
                .map(EventoResumoDto::de).toList();
    }

    /** Detalhe com os vizinhos na ordem cronologica do acervo inteiro (atravessa os periodos). */
    public EventoDetalheDto buscarEvento(String slug) {
        List<Evento> ordem = emOrdem();
        for (int i = 0; i < ordem.size(); i++) {
            if (ordem.get(i).getSlug().equals(slug)) {
                return EventoDetalheDto.de(ordem.get(i),
                        i > 0 ? ordem.get(i - 1) : null,
                        i < ordem.size() - 1 ? ordem.get(i + 1) : null);
            }
        }
        throw new RecursoNaoEncontradoException("Evento nao encontrado: " + slug);
    }

    /** Todos os eventos na ordem cronologica crescente (ver {@link Cronologia}). */
    private List<Evento> emOrdem() {
        return eventos.findAll().stream().sorted(Cronologia.ORDEM).toList();
    }

    public List<PersonagemResumoDto> listarPersonagens() {
        return personagens.findAll().stream().map(PersonagemResumoDto::de)
                .sorted(Ordem.porNome(PersonagemResumoDto::nome, PersonagemResumoDto::slug)).toList();
    }

    public PersonagemDetalheDto buscarPersonagem(String slug) {
        return personagens.findBySlug(slug)
                .map(PersonagemDetalheDto::de)
                .orElseThrow(() -> new RecursoNaoEncontradoException("Personagem nao encontrado: " + slug));
    }

    public List<TecnologiaResumoDto> listarTecnologias() {
        return tecnologias.findAll().stream().map(TecnologiaResumoDto::de)
                .sorted(Ordem.porNome(TecnologiaResumoDto::nome, TecnologiaResumoDto::slug)).toList();
    }

    public TecnologiaDetalheDto buscarTecnologia(String slug) {
        return tecnologias.findBySlug(slug)
                .map(TecnologiaDetalheDto::de)
                .orElseThrow(() -> new RecursoNaoEncontradoException("Tecnologia nao encontrada: " + slug));
    }

    public List<ExposicaoResumoDto> listarExposicoes() {
        // em ordem cronologica: pela data do evento mais antigo de cada exposicao; empate pela ordem curatorial
        return exposicoes.findAllByOrderByOrdemAsc().stream()
                .sorted(java.util.Comparator
                        .comparing((Exposicao x) -> x.getEventos().stream().min(Cronologia.ORDEM).orElse(null),
                                java.util.Comparator.nullsLast(Cronologia.ORDEM))
                        .thenComparing(Exposicao::getOrdem))
                .map(ExposicaoResumoDto::de).toList();
    }

    public ExposicaoDetalheDto buscarExposicao(String slug) {
        return exposicoes.findBySlug(slug)
                .map(ExposicaoDetalheDto::de)
                .orElseThrow(() -> new RecursoNaoEncontradoException("Exposicao nao encontrada: " + slug));
    }

    public List<FonteDto> listarFontes() {
        return fontes.findAll().stream().map(FonteDto::de).sorted(Ordem.FONTES).toList();
    }

    public BuscaDto buscar(String termo) {
        return buscar(termo, OrdemBusca.RELEVANCIA);
    }

    /**
     * Busca por termo. {@code RELEVANCIA}: primeiro os eventos com o termo no titulo ou no resumo,
     * depois os que so o citam no texto ampliado (cada grupo em ordem cronologica).
     * {@code CRONOLOGICA}: todos os achados em ordem cronologica crescente.
     */
    public BuscaDto buscar(String termo, OrdemBusca ordem) {
        if (termo == null || termo.trim().length() < TAMANHO_MINIMO_BUSCA) {
            throw new RequisicaoInvalidaException(
                    "O termo de busca precisa ter ao menos " + TAMANHO_MINIMO_BUSCA + " caracteres");
        }
        String alvo = Texto.normalizar(termo.trim());
        // primeiro os eventos que tem o termo no titulo ou no resumo; depois os que so o citam no texto ampliado
        List<Evento> todos = emOrdem();
        List<Evento> noResumo = todos.stream()
                .filter(e -> Texto.contem(e.getTitulo(), alvo) || Texto.contem(e.getResumo(), alvo))
                .toList();
        // conjunto: "ja achado?" custa O(1); com a lista, cada consulta percorreria os achados (O(n) por evento)
        Set<Evento> jaAchados = new HashSet<>(noResumo);
        List<Evento> noTexto = todos.stream()
                .filter(e -> !jaAchados.contains(e) && Texto.contem(Texto.semMarcacao(e.getTexto()), alvo))
                .toList();
        java.util.stream.Stream<Evento> achados = java.util.stream.Stream.concat(noResumo.stream(), noTexto.stream());
        if (ordem == OrdemBusca.CRONOLOGICA) {
            achados = achados.sorted(Cronologia.ORDEM);
        }
        List<EventoResumoDto> achadosEventos = achados.map(EventoResumoDto::de).toList();
        List<PersonagemResumoDto> achadosPersonagens = personagens.findAll().stream()
                .filter(p -> Texto.contem(p.getNome(), alvo))
                .map(PersonagemResumoDto::de)
                .sorted(Ordem.porNome(PersonagemResumoDto::nome, PersonagemResumoDto::slug)).toList();
        List<TecnologiaResumoDto> achadasTecnologias = tecnologias.findAll().stream()
                .filter(t -> Texto.contem(t.getNome(), alvo))
                .map(TecnologiaResumoDto::de)
                .sorted(Ordem.porNome(TecnologiaResumoDto::nome, TecnologiaResumoDto::slug)).toList();
        return new BuscaDto(termo.trim(), achadosEventos, achadosPersonagens, achadasTecnologias);
    }
}
