package br.com.museudosoftware.dto;

import br.com.museudosoftware.dominio.Fonte;
import br.com.museudosoftware.dto.Dtos.FonteDto;
import br.com.museudosoftware.dto.Dtos.RefDto;
import java.text.Collator;
import java.util.Collection;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;

/**
 * Ordem das listas que vem de tabelas de ligacao (fontes, personagens e tecnologias de um verbete).
 * Essas tabelas nao guardam ordem; sem ordenar aqui, o H2 e o PostgreSQL devolvem as listas em ordens
 * diferentes. A ordenacao e feita em Java, e nao no banco, para nao depender da collation instalada.
 */
public final class Ordem {

    private static final Collator PT_BR = Collator.getInstance(Locale.of("pt", "BR"));

    static {
        PT_BR.setStrength(Collator.SECONDARY); // ignora maiusculas e minusculas, considera acentos
    }

    private static final Comparator<String> TEXTO = Comparator.nullsLast((a, b) -> PT_BR.compare(a, b));

    public static final Comparator<RefDto> REFS = Comparator.comparing(RefDto::nome, TEXTO)
            .thenComparing(RefDto::slug, Comparator.nullsLast(Comparator.naturalOrder()));

    public static final Comparator<FonteDto> FONTES = Comparator.comparing(FonteDto::titulo, TEXTO)
            .thenComparing(FonteDto::url, Comparator.nullsLast(Comparator.naturalOrder()));

    /** Ordem alfabetica em portugues por um campo de texto, com o slug como desempate. */
    public static <T> Comparator<T> porNome(java.util.function.Function<T, String> nome,
                                            java.util.function.Function<T, String> slug) {
        return Comparator.comparing(nome, TEXTO).thenComparing(slug, Comparator.nullsLast(Comparator.naturalOrder()));
    }

    private Ordem() {
    }

    public static List<FonteDto> fontes(Collection<Fonte> fontes) {
        return fontes.stream().map(FonteDto::de).sorted(FONTES).toList();
    }
}
