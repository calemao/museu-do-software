package br.com.museudosoftware.repositorio;

import br.com.museudosoftware.dominio.Fonte;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface FonteRepository extends JpaRepository<Fonte, Long> {

    List<Fonte> findAllByOrderByTituloAsc();
}
