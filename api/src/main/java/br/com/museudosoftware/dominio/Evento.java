package br.com.museudosoftware.dominio;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.JoinTable;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.OrderBy;
import jakarta.persistence.Table;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

@Entity
@Table(name = "evento")
public class Evento {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "periodo_id")
    private Periodo periodo;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "eixo_id")
    private Eixo eixo;

    private String slug;

    @Column(length = 300)
    private String titulo;

    @Column(length = 2000)
    private String resumo;

    @Column(length = 20000)
    private String texto;

    private String dataExibicao;

    private Integer ano;

    private Integer mes;

    private Integer dia;

    /** Ano final quando a data e um intervalo (ex.: 1942–1945). A ordenacao usa sempre o inicio. */
    private Integer anoFim;

    /** Data aproximada: exibida com "cerca de"; nunca recebe mes ou dia inventados. */
    private boolean dataAproximada;

    /** Divergencias entre fontes ou ressalvas sobre a data, exibidas na ficha do verbete. */
    @Column(length = 1000)
    private String notaData;

    @Enumerated(EnumType.STRING)
    @JdbcTypeCode(SqlTypes.VARCHAR)
    private Precisao precisao;

    private boolean brasil;

    private String categoria;

    @Enumerated(EnumType.STRING)
    @JdbcTypeCode(SqlTypes.VARCHAR)
    private Prioridade prioridade;

    @Column(length = 4000)
    private String observacao;

    @ManyToMany
    @JoinTable(name = "evento_fonte",
            joinColumns = @JoinColumn(name = "evento_id"),
            inverseJoinColumns = @JoinColumn(name = "fonte_id"))
    private Set<Fonte> fontes = new LinkedHashSet<>();

    @ManyToMany
    @JoinTable(name = "evento_personagem",
            joinColumns = @JoinColumn(name = "evento_id"),
            inverseJoinColumns = @JoinColumn(name = "personagem_id"))
    private Set<Personagem> personagens = new LinkedHashSet<>();

    @ManyToMany
    @JoinTable(name = "evento_tecnologia",
            joinColumns = @JoinColumn(name = "evento_id"),
            inverseJoinColumns = @JoinColumn(name = "tecnologia_id"))
    private Set<Tecnologia> tecnologias = new LinkedHashSet<>();

    @ManyToMany
    @JoinTable(name = "evento_relacao",
            joinColumns = @JoinColumn(name = "evento_id"),
            inverseJoinColumns = @JoinColumn(name = "relacionado_id"))
    private Set<Evento> relacionados = new LinkedHashSet<>();

    @OneToMany(mappedBy = "evento")
    @OrderBy("ordem ASC")
    private List<Midia> midias = new ArrayList<>();

    protected Evento() {
    }

    public Long getId() { return id; }
    public Periodo getPeriodo() { return periodo; }
    public Eixo getEixo() { return eixo; }
    public String getSlug() { return slug; }
    public String getTitulo() { return titulo; }
    public String getResumo() { return resumo; }
    public String getTexto() { return texto; }
    public String getDataExibicao() { return dataExibicao; }
    public Integer getAno() { return ano; }
    public Integer getMes() { return mes; }
    public Integer getDia() { return dia; }
    public Integer getAnoFim() { return anoFim; }
    public boolean isDataAproximada() { return dataAproximada; }
    public String getNotaData() { return notaData; }
    public Precisao getPrecisao() { return precisao; }
    public boolean isBrasil() { return brasil; }
    public String getCategoria() { return categoria; }
    public Prioridade getPrioridade() { return prioridade; }
    public String getObservacao() { return observacao; }
    public Set<Fonte> getFontes() { return fontes; }
    public Set<Personagem> getPersonagens() { return personagens; }
    public Set<Tecnologia> getTecnologias() { return tecnologias; }
    public Set<Evento> getRelacionados() { return relacionados; }
    public List<Midia> getMidias() { return midias; }
}
