package br.com.museudosoftware.repositorio;

import br.com.museudosoftware.dominio.Sessao;
import org.springframework.data.jpa.repository.JpaRepository;

public interface SessaoRepository extends JpaRepository<Sessao, String> {
}
