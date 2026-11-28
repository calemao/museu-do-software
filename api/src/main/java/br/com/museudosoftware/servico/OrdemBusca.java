package br.com.museudosoftware.servico;

/** Ordem dos eventos encontrados pela busca. */
public enum OrdemBusca {
    /** Termo no titulo ou no resumo primeiro; depois termo so no texto ampliado. */
    RELEVANCIA,
    /** Todos os achados em ordem cronologica crescente. */
    CRONOLOGICA
}
