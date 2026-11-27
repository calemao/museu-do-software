package br.com.museudosoftware.dominio;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.JoinTable;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.Table;
import java.util.LinkedHashSet;
import java.util.Set;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

@Entity
@Table(name = "personagem")
public class Personagem {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String slug;

    private String nome;

    @Enumerated(EnumType.STRING)
    @JdbcTypeCode(SqlTypes.VARCHAR)
    private TipoPersonagem tipo;

    private Integer anoNascimento;

    private Integer anoFalecimento;

    private String pais;

    @Column(length = 8000)
    private String biografia;

    @ManyToMany
    @JoinTable(name = "personagem_fonte",
            joinColumns = @JoinColumn(name = "personagem_id"),
            inverseJoinColumns = @JoinColumn(name = "fonte_id"))
    private Set<Fonte> fontes = new LinkedHashSet<>();

    @ManyToMany(mappedBy = "personagens")
    private Set<Evento> eventos = new LinkedHashSet<>();

    protected Personagem() {
    }

    public Long getId() { return id; }
    public String getSlug() { return slug; }
    public String getNome() { return nome; }
    public TipoPersonagem getTipo() { return tipo; }
    public Integer getAnoNascimento() { return anoNascimento; }
    public Integer getAnoFalecimento() { return anoFalecimento; }
    public String getPais() { return pais; }
    public String getBiografia() { return biografia; }
    public Set<Fonte> getFontes() { return fontes; }
    public Set<Evento> getEventos() { return eventos; }
}
