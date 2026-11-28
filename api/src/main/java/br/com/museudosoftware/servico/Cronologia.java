package br.com.museudosoftware.servico;

import br.com.museudosoftware.dominio.Evento;
import java.util.Comparator;

/**
 * Ordem cronologica crescente do acervo, usada em todas as listas da API.
 *
 * <p>Regras: primeiro o periodo (Primordios a Era Digital e IA), depois a data de inicio.
 * Ano, mes e dia sao comparados como numeros, nunca como texto. Quando o mes ou o dia nao
 * estao confirmados, o evento vem antes dos eventos do mesmo ano (ou mes) com data completa,
 * como se a data apontasse para o inicio do intervalo conhecido. Intervalos ("1942–1945",
 * "Anos 1960") sao ordenados pelo ano de inicio. O desempate final e a ordem de cadastro.
 */
public final class Cronologia {

    private Cronologia() {
    }

    /**
     * Chave numerica equivalente a ordem do acervo dentro do periodo:
     * {@code ((ano * 100 + mes) * 100 + dia) * 100000 + id}, com mes e dia nulos valendo 0.
     * Enviada ao front para que ele ordene listas combinadas sem comparar datas como texto.
     */
    public static long chave(Evento e) {
        long ano = e.getAno() == null ? 0 : e.getAno();
        long mes = e.getMes() == null ? 0 : e.getMes();
        long dia = e.getDia() == null ? 0 : e.getDia();
        long id = e.getId() == null ? 0 : e.getId();
        return ((ano * 100 + mes) * 100 + dia) * 100_000L + id;
    }

    public static final Comparator<Evento> ORDEM = Comparator
            .comparing((Evento e) -> e.getPeriodo().getOrdem())
            .thenComparingLong(Cronologia::chave);
}
