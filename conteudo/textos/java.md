@@ fontes
Java (programming language) || Wikipédia (en) || Enciclopédia || || https://en.wikipedia.org/wiki/Java_(programming_language)
JDK Project: releases || OpenJDK || Documentação oficial || || https://openjdk.org/projects/jdk/
James Gosling, Fellow 2019 || Computer History Museum || Página de museu || 2019 || https://www.computerhistory.org/fellowawards/hall/james-gosling/
@@ texto
## Contexto: um projeto que não era para a Web

Em junho de 1991, James Gosling, Mike Sheridan e Patrick Naughton, da Sun Microsystems, começaram o **Green Project**, um esforço para criar software para uma nova geração de aparelhos eletrônicos. A linguagem que nasceu ali se chamou primeiro **Oak**, por causa de um carvalho em frente à sala de Gosling, depois **Green** e, por fim, **Java**, nome do café originário da ilha indonésia de Java.

[[imagem 1]]

## A virada: a Web

Quando a [World Wide Web](/evento/world-wide-web) começou a se espalhar, a Sun percebeu que uma linguagem capaz de rodar em qualquer computador era exatamente o que a internet precisava. O Java foi apresentado em 23 de maio de 1995, e o **JDK 1.0** saiu em janeiro de 1996, com a promessa resumida no lema *"write once, run anywhere"* (escreva uma vez, rode em qualquer lugar). Os principais navegadores logo passaram a executar **applets**, pequenos programas Java embutidos em páginas, e a linguagem ganhou popularidade rapidamente.

## Como o Java cumpre a promessa: a máquina virtual

O segredo é uma camada intermediária. O código Java não é traduzido diretamente para as instruções de um processador específico, mas para **bytecode**, um formato neutro. Quem executa esse bytecode é a **Java Virtual Machine (JVM)**, que existe para cada sistema operacional. O mesmo arquivo compilado roda em Windows, Linux ou macOS, desde que haja uma JVM.

[[interativo jvm]]

## Como é programar em Java

O Java foi pensado para ser familiar a quem já conhecia [C](/evento/linguagem-c) e C++, mas mais seguro. É orientado a objetos, e a memória é liberada automaticamente por um **coletor de lixo** (*garbage collector*): o programador cria objetos, e a JVM recupera a memória quando eles deixam de ser usados. Este é o mesmo problema mostrado nos verbetes de [FORTRAN](/evento/fortran), [COBOL](/evento/cobol-codasyl) e C:

```java Soma de 1 a 100 em Java
public class Soma {
    public static void main(String[] args) {
        int soma = 0;
        for (int i = 1; i <= 100; i++) {
            soma += i;
        }
        System.out.println(soma);
    }
}
```

Repare na herança do C (o `for`, as chaves, o `+=`) e na estrutura típica do Java: até o programa mais simples fica dentro de uma classe.

## Evolução da plataforma

- **1998:** a versão J2SE 1.2, chamada de "Java 2", amplia muito a biblioteca padrão.
- **2004:** o Java 5 traz os *generics*, tipos parametrizados como `List<String>`.
- **2006 e 2007:** a Sun libera a JVM como software livre, sob a GPL, em novembro de 2006, e conclui a abertura do código central em maio de 2007, dando origem ao **OpenJDK**.
- **2010:** a Oracle conclui a compra da Sun em 27 de janeiro; James Gosling deixa a empresa em abril.
- **2014:** o Java 8 introduz as expressões lambda, aproximando a linguagem da programação funcional.
- **2018 em diante:** a partir do Java 10, lançado em março de 2018, sai uma nova versão a cada seis meses. Algumas recebem suporte de longo prazo (LTS), como o Java 11 (2018), 17 (2021), 21 (2023) e 25, lançado em 16 de setembro de 2025.

## Impacto

O Java se tornou uma das principais linguagens de sistemas corporativos: bancos, governos e grandes empresas adotaram a plataforma pela portabilidade, pela biblioteca extensa e pela estabilidade das versões. A ideia de uma máquina virtual que isola o programa do hardware influenciou outras plataformas, e o ecossistema da JVM passou a abrigar outras linguagens. O Java também foi a linguagem base dos aplicativos Android em seus primeiros anos.

> **Curiosidade.** O próprio backend deste museu, que entrega os verbetes que você está lendo, é escrito em Java, com o framework Spring Boot.

## Linha do tempo

:: 06/1991 | Começa o Green Project na Sun.
:: 23/05/1995 | Apresentação do Java.
:: 01/1996 | Lançamento do JDK 1.0.
:: 11/2006 | A JVM é liberada sob a GPL; nasce o caminho para o OpenJDK.
:: 27/01/2010 | A Oracle conclui a compra da Sun.
:: 03/2018 | Java 10 inaugura as versões semestrais.
:: 16/09/2025 | Lançamento do Java 25, versão LTS.
