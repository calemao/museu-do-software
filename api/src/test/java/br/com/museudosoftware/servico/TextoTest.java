package br.com.museudosoftware.servico;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import org.junit.jupiter.api.Test;

class TextoTest {

    @Test
    void normalizaAcentosEMaiusculas() {
        assertEquals("computacao", Texto.normalizar("COMPUTAÇÃO"));
        assertEquals("", Texto.normalizar(null));
    }

    @Test
    void contemIgnoraAcentosEMaiusculas() {
        assertTrue(Texto.contem("Marco Civil da Internet", Texto.normalizar("INTERNET")));
        assertTrue(Texto.contem("Fundação do Serpro", Texto.normalizar("fundacao")));
        assertFalse(Texto.contem("Fundação do Serpro", Texto.normalizar("cobol")));
    }
}
