package br.com.museudosoftware.dominio;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "periodo")
public class Periodo {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String slug;

    private String nome;

    private Integer anoInicio;

    private Integer anoFim;

    @Column(length = 2000)
    private String descricao;

    private Integer ordem;

    protected Periodo() {
    }

    public Long getId() { return id; }
    public String getSlug() { return slug; }
    public String getNome() { return nome; }
    public Integer getAnoInicio() { return anoInicio; }
    public Integer getAnoFim() { return anoFim; }
    public String getDescricao() { return descricao; }
    public Integer getOrdem() { return ordem; }
}
