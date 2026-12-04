package br.com.museudosoftware.repositorio;

import br.com.museudosoftware.dominio.Fonte;
import org.springframework.data.jpa.repository.JpaRepository;

/** A ordem das fontes e feita em Java (dto.Ordem), para nao depender da collation do banco. */
public interface FonteRepository extends JpaRepository<Fonte, Long> {
}
