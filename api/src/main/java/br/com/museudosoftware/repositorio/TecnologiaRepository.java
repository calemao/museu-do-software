package br.com.museudosoftware.repositorio;

import br.com.museudosoftware.dominio.Tecnologia;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface TecnologiaRepository extends JpaRepository<Tecnologia, Long> {

    Optional<Tecnologia> findBySlug(String slug);
}
