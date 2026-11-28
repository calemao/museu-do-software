package br.com.museudosoftware.dominio;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

/** Imagem (ou outra midia) de um verbete, com credito, licenca e pagina de origem. */
@Entity
@Table(name = "midia")
public class Midia {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(length = 30)
    private String tipo;

    @Column(length = 1000)
    private String url;

    @Column(length = 500)
    private String legenda;

    @Column(name = "texto_alternativo", length = 500)
    private String textoAlternativo;

    @Column(length = 300)
    private String credito;

    @Column(length = 200)
    private String licenca;

    @Column(name = "fonte_url", length = 1000)
    private String fonteUrl;

    private int ordem;

    private boolean provisoria;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "evento_id")
    private Evento evento;

    protected Midia() {
    }

    public Long getId() { return id; }
    public String getTipo() { return tipo; }
    public String getUrl() { return url; }
    public String getLegenda() { return legenda; }
    public String getTextoAlternativo() { return textoAlternativo; }
    public String getCredito() { return credito; }
    public String getLicenca() { return licenca; }
    public String getFonteUrl() { return fonteUrl; }
    public int getOrdem() { return ordem; }
    public boolean isProvisoria() { return provisoria; }
    public Evento getEvento() { return evento; }
}
