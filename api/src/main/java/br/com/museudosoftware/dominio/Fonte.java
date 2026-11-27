package br.com.museudosoftware.dominio;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.LocalDate;

@Entity
@Table(name = "fonte")
public class Fonte {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(length = 500)
    private String titulo;

    @Column(length = 500)
    private String autores;

    private String tipo;

    private Integer anoPublicacao;

    @Column(length = 1000)
    private String url;

    private LocalDate acessadoEm;

    protected Fonte() {
    }

    public Long getId() { return id; }
    public String getTitulo() { return titulo; }
    public String getAutores() { return autores; }
    public String getTipo() { return tipo; }
    public Integer getAnoPublicacao() { return anoPublicacao; }
    public String getUrl() { return url; }
    public LocalDate getAcessadoEm() { return acessadoEm; }
}
