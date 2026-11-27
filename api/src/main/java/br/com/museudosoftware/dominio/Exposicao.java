package br.com.museudosoftware.dominio;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.JoinTable;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.OrderColumn;
import jakarta.persistence.Table;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "exposicao")
public class Exposicao {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String slug;

    private String titulo;

    @Column(length = 2000)
    private String descricao;

    private Integer ordem;

    /** A coluna exposicao_evento.ordem guarda a posicao do evento, comecando em 0. */
    @ManyToMany
    @JoinTable(name = "exposicao_evento",
            joinColumns = @JoinColumn(name = "exposicao_id"),
            inverseJoinColumns = @JoinColumn(name = "evento_id"))
    @OrderColumn(name = "ordem")
    private List<Evento> eventos = new ArrayList<>();

    protected Exposicao() {
    }

    public Long getId() { return id; }
    public String getSlug() { return slug; }
    public String getTitulo() { return titulo; }
    public String getDescricao() { return descricao; }
    public Integer getOrdem() { return ordem; }
    public List<Evento> getEventos() { return eventos; }
}
