package br.com.museudosoftware.dto;

import br.com.museudosoftware.dominio.AlvoTipo;
import br.com.museudosoftware.dominio.Eixo;
import br.com.museudosoftware.dominio.Evento;
import br.com.museudosoftware.dominio.Fonte;
import br.com.museudosoftware.dominio.Interacao;
import br.com.museudosoftware.dominio.Midia;
import br.com.museudosoftware.dominio.Periodo;
import br.com.museudosoftware.dominio.Prioridade;
import br.com.museudosoftware.dominio.Precisao;
import br.com.museudosoftware.dominio.Exposicao;
import br.com.museudosoftware.dominio.Personagem;
import br.com.museudosoftware.dominio.Sessao;
import br.com.museudosoftware.dominio.Tecnologia;
import br.com.museudosoftware.dominio.TipoPersonagem;
import br.com.museudosoftware.dominio.TipoEvento;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

/** Objetos de entrada e saida da API. */
public final class Dtos {

    private Dtos() {
    }

    public record EixoDto(String slug, String nome, String descricao) {
        public static EixoDto de(Eixo e) {
            return new EixoDto(e.getSlug(), e.getNome(), e.getDescricao());
        }
    }

    public record PeriodoDto(String slug, String nome, Integer anoInicio, Integer anoFim,
                             String descricao, Integer ordem) {
        public static PeriodoDto de(Periodo p) {
            return new PeriodoDto(p.getSlug(), p.getNome(), p.getAnoInicio(), p.getAnoFim(),
                    p.getDescricao(), p.getOrdem());
        }
    }

    public record FonteDto(String titulo, String autores, String tipo, Integer anoPublicacao,
                           String url, LocalDate acessadoEm) {
        public static FonteDto de(Fonte f) {
            return new FonteDto(f.getTitulo(), f.getAutores(), f.getTipo(), f.getAnoPublicacao(),
                    f.getUrl(), f.getAcessadoEm());
        }
    }

    public record EventoResumoDto(String slug, String titulo, String resumo, String dataExibicao,
                                  Integer ano, boolean brasil, String categoria,
                                  Prioridade prioridade, String periodoSlug, String eixoSlug) {
        public static EventoResumoDto de(Evento e) {
            return new EventoResumoDto(e.getSlug(), e.getTitulo(), e.getResumo(), e.getDataExibicao(),
                    e.getAno(), e.isBrasil(), e.getCategoria(), e.getPrioridade(),
                    e.getPeriodo().getSlug(), e.getEixo().getSlug());
        }
    }

    public record RefDto(String slug, String nome) {
    }

    public record EventoDetalheDto(String slug, String titulo, String resumo, String texto,
                                   String dataExibicao, Integer ano, Integer mes, Integer dia,
                                   Precisao precisao, boolean brasil, String categoria,
                                   Prioridade prioridade, String periodoSlug, String eixoSlug,
                                   List<FonteDto> fontes, List<RefDto> personagens,
                                   List<RefDto> tecnologias, List<EventoResumoDto> relacionados,
                                   List<MidiaDto> midias) {
        public static EventoDetalheDto de(Evento e) {
            return new EventoDetalheDto(e.getSlug(), e.getTitulo(), e.getResumo(), e.getTexto(),
                    e.getDataExibicao(), e.getAno(), e.getMes(), e.getDia(), e.getPrecisao(),
                    e.isBrasil(), e.getCategoria(), e.getPrioridade(), e.getPeriodo().getSlug(),
                    e.getEixo().getSlug(),
                    e.getFontes().stream().map(FonteDto::de).toList(),
                    e.getPersonagens().stream().map(p -> new RefDto(p.getSlug(), p.getNome())).toList(),
                    e.getTecnologias().stream().map(t -> new RefDto(t.getSlug(), t.getNome())).toList(),
                    e.getRelacionados().stream().map(EventoResumoDto::de).toList(),
                    e.getMidias().stream().map(MidiaDto::de).toList());
        }
    }

    /** Imagem de um verbete. {@code provisoria = true}: material protegido em uso academico interno. */
    public record MidiaDto(String tipo, String url, String legenda, String textoAlternativo,
                           String credito, String licenca, String fonteUrl, boolean provisoria) {
        public static MidiaDto de(Midia m) {
            return new MidiaDto(m.getTipo(), m.getUrl(), m.getLegenda(), m.getTextoAlternativo(),
                    m.getCredito(), m.getLicenca(), m.getFonteUrl(), m.isProvisoria());
        }
    }

    public record PersonagemResumoDto(String slug, String nome, TipoPersonagem tipo,
                                      Integer anoNascimento, Integer anoFalecimento, String pais) {
        public static PersonagemResumoDto de(Personagem p) {
            return new PersonagemResumoDto(p.getSlug(), p.getNome(), p.getTipo(),
                    p.getAnoNascimento(), p.getAnoFalecimento(), p.getPais());
        }
    }

    public record PersonagemDetalheDto(String slug, String nome, TipoPersonagem tipo,
                                       Integer anoNascimento, Integer anoFalecimento, String pais,
                                       String biografia, List<FonteDto> fontes,
                                       List<EventoResumoDto> eventos) {
        public static PersonagemDetalheDto de(Personagem p) {
            return new PersonagemDetalheDto(p.getSlug(), p.getNome(), p.getTipo(),
                    p.getAnoNascimento(), p.getAnoFalecimento(), p.getPais(), p.getBiografia(),
                    p.getFontes().stream().map(FonteDto::de).toList(),
                    p.getEventos().stream().map(EventoResumoDto::de).toList());
        }
    }

    public record TecnologiaResumoDto(String slug, String nome, String categoria, Integer anoCriacao) {
        public static TecnologiaResumoDto de(Tecnologia t) {
            return new TecnologiaResumoDto(t.getSlug(), t.getNome(), t.getCategoria(), t.getAnoCriacao());
        }
    }

    public record TecnologiaDetalheDto(String slug, String nome, String categoria, Integer anoCriacao,
                                       String descricao, List<FonteDto> fontes,
                                       List<EventoResumoDto> eventos) {
        public static TecnologiaDetalheDto de(Tecnologia t) {
            return new TecnologiaDetalheDto(t.getSlug(), t.getNome(), t.getCategoria(), t.getAnoCriacao(),
                    t.getDescricao(), t.getFontes().stream().map(FonteDto::de).toList(),
                    t.getEventos().stream().map(EventoResumoDto::de).toList());
        }
    }

    public record ExposicaoResumoDto(String slug, String titulo, String descricao, Integer ordem) {
        public static ExposicaoResumoDto de(Exposicao e) {
            return new ExposicaoResumoDto(e.getSlug(), e.getTitulo(), e.getDescricao(), e.getOrdem());
        }
    }

    public record ExposicaoDetalheDto(String slug, String titulo, String descricao, Integer ordem,
                                      List<EventoResumoDto> eventos) {
        public static ExposicaoDetalheDto de(Exposicao e) {
            return new ExposicaoDetalheDto(e.getSlug(), e.getTitulo(), e.getDescricao(), e.getOrdem(),
                    e.getEventos().stream().map(EventoResumoDto::de).toList());
        }
    }

    public record BuscaDto(String termo, List<EventoResumoDto> eventos,
                           List<PersonagemResumoDto> personagens, List<TecnologiaResumoDto> tecnologias) {
    }

    public record SessaoRequest(@Size(max = 60) String dispositivo) {
    }

    public record SessaoResponse(String id, LocalDateTime iniciadaEm) {
        public static SessaoResponse de(Sessao s) {
            return new SessaoResponse(s.getId(), s.getIniciadaEm());
        }
    }

    public record InteracaoRequest(@NotBlank @Size(max = 36) String sessaoId,
                                   @NotNull TipoEvento tipoEvento,
                                   @NotBlank @Size(max = 60) String tela,
                                   AlvoTipo alvoTipo,
                                   @Size(max = 120) String alvoId) {
    }

    public record InteracaoResponse(Long id, String sessaoId, TipoEvento tipoEvento, String tela,
                                    AlvoTipo alvoTipo, String alvoId, LocalDateTime ocorridoEm) {
        public static InteracaoResponse de(Interacao i) {
            return new InteracaoResponse(i.getId(), i.getSessaoId(), i.getTipoEvento(), i.getTela(),
                    i.getAlvoTipo(), i.getAlvoId(), i.getOcorridoEm());
        }
    }

    public record EstatisticasDto(long totalSessoes, long totalInteracoes,
                                  Map<String, Long> porTipoEvento, Map<String, Long> porTela) {
    }
}
