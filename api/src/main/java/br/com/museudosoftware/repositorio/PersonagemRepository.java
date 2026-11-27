package br.com.museudosoftware.repositorio;

import br.com.museudosoftware.dominio.Personagem;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PersonagemRepository extends JpaRepository<Personagem, Long> {

    List<Personagem> findAllByOrderByNomeAsc();

    Optional<Personagem> findBySlug(String slug);
}
