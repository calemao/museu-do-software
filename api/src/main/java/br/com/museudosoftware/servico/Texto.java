package br.com.museudosoftware.servico;

import java.text.Normalizer;
import java.util.Locale;

/** Utilitario de texto para a busca: ignora acentos e diferenca entre maiusculas e minusculas. */
final class Texto {

    private Texto() {
    }

    static String normalizar(String texto) {
        if (texto == null) {
            return "";
        }
        return Normalizer.normalize(texto, Normalizer.Form.NFD)
                .replaceAll("\\p{M}", "")
                .toLowerCase(Locale.ROOT);
    }

    /** Tira do texto ampliado as marcacoes que nao sao conteudo: [[imagem 1]], [[interativo jvm]] e o destino dos links. */
    static String semMarcacao(String texto) {
        if (texto == null) {
            return "";
        }
        return texto.replaceAll("\\[\\[[^\\]]*\\]\\]", " ").replaceAll("\\]\\([^)]*\\)", "]");
    }

    static boolean contem(String texto, String termoNormalizado) {
        return normalizar(texto).contains(termoNormalizado);
    }
}
