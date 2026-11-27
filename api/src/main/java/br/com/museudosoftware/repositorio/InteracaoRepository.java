package br.com.museudosoftware.repositorio;

import br.com.museudosoftware.dominio.Interacao;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

public interface InteracaoRepository extends JpaRepository<Interacao, Long> {

    @Query("select i.tipoEvento, count(i) from Interacao i group by i.tipoEvento")
    List<Object[]> contarPorTipoEvento();

    @Query("select i.tela, count(i) from Interacao i group by i.tela")
    List<Object[]> contarPorTela();
}
