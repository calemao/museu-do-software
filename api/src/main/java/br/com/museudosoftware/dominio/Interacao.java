package br.com.museudosoftware.dominio;

import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.LocalDateTime;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

@Entity
@Table(name = "interacao")
public class Interacao {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String sessaoId;

    @Enumerated(EnumType.STRING)
    @JdbcTypeCode(SqlTypes.VARCHAR)
    private TipoEvento tipoEvento;

    private String tela;

    @Enumerated(EnumType.STRING)
    @JdbcTypeCode(SqlTypes.VARCHAR)
    private AlvoTipo alvoTipo;

    private String alvoId;

    private LocalDateTime ocorridoEm;

    protected Interacao() {
    }

    public Interacao(String sessaoId, TipoEvento tipoEvento, String tela,
                     AlvoTipo alvoTipo, String alvoId, LocalDateTime ocorridoEm) {
        this.sessaoId = sessaoId;
        this.tipoEvento = tipoEvento;
        this.tela = tela;
        this.alvoTipo = alvoTipo;
        this.alvoId = alvoId;
        this.ocorridoEm = ocorridoEm;
    }

    public Long getId() { return id; }
    public String getSessaoId() { return sessaoId; }
    public TipoEvento getTipoEvento() { return tipoEvento; }
    public String getTela() { return tela; }
    public AlvoTipo getAlvoTipo() { return alvoTipo; }
    public String getAlvoId() { return alvoId; }
    public LocalDateTime getOcorridoEm() { return ocorridoEm; }
}
