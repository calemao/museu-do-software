package br.com.museudosoftware.repositorio;

import br.com.museudosoftware.dominio.Evento;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface EventoRepository extends JpaRepository<Evento, Long> {

    /** Sem ordem no banco: a ordem cronologica e aplicada por {@code Cronologia.ORDEM}. */
    List<Evento> findByPeriodoSlug(String slug);

    Optional<Evento> findBySlug(String slug);
}
