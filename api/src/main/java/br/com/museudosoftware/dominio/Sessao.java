package br.com.museudosoftware.dominio;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.time.LocalDateTime;

@Entity
@Table(name = "sessao")
public class Sessao {

    @Id
    private String id;

    private LocalDateTime iniciadaEm;

    private String dispositivo;

    protected Sessao() {
    }

    public Sessao(String id, LocalDateTime iniciadaEm, String dispositivo) {
        this.id = id;
        this.iniciadaEm = iniciadaEm;
        this.dispositivo = dispositivo;
    }

    public String getId() { return id; }
    public LocalDateTime getIniciadaEm() { return iniciadaEm; }
    public String getDispositivo() { return dispositivo; }
}
