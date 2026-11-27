package br.com.museudosoftware.repositorio;

import br.com.museudosoftware.dominio.Exposicao;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ExposicaoRepository extends JpaRepository<Exposicao, Long> {

    List<Exposicao> findAllByOrderByOrdemAsc();

    Optional<Exposicao> findBySlug(String slug);
}
