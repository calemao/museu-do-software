package br.com.museudosoftware.dominio;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.JoinTable;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.Table;
import java.util.LinkedHashSet;
import java.util.Set;

@Entity
@Table(name = "tecnologia")
public class Tecnologia {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String slug;

    private String nome;

    private String categoria;

    private Integer anoCriacao;

    @Column(length = 4000)
    private String descricao;

    @ManyToMany
    @JoinTable(name = "tecnologia_fonte",
            joinColumns = @JoinColumn(name = "tecnologia_id"),
            inverseJoinColumns = @JoinColumn(name = "fonte_id"))
    private Set<Fonte> fontes = new LinkedHashSet<>();

    @ManyToMany(mappedBy = "tecnologias")
    private Set<Evento> eventos = new LinkedHashSet<>();

    protected Tecnologia() {
    }

    public Long getId() { return id; }
    public String getSlug() { return slug; }
    public String getNome() { return nome; }
    public String getCategoria() { return categoria; }
    public Integer getAnoCriacao() { return anoCriacao; }
    public String getDescricao() { return descricao; }
    public Set<Fonte> getFontes() { return fontes; }
    public Set<Evento> getEventos() { return eventos; }
}
