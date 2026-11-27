package br.com.museudosoftware.repositorio;

import br.com.museudosoftware.dominio.Periodo;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PeriodoRepository extends JpaRepository<Periodo, Long> {

    List<Periodo> findAllByOrderByOrdemAsc();

    Optional<Periodo> findBySlug(String slug);
}
