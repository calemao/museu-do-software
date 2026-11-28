import java.util.Arrays;
import java.util.Random;

/**
 * Experimento do relatório "A Evolução da Computação e seus Impactos na Complexidade de Algoritmos".
 *
 * Compara a ordenação por inserção, O(n²), com a ordenação por intercalação (merge sort), O(n log n),
 * sobre vetores de inteiros aleatórios. Cada tamanho é medido várias vezes e o resultado é a mediana.
 *
 * Uso: java Ordenacao.java [execucoes] > resultados.csv
 */
public class Ordenacao {

    static final long SEMENTE = 20261205L;          // fixa: todos os algoritmos recebem os mesmos dados
    static final int[] TAMANHOS = {1_000, 2_000, 4_000, 8_000, 16_000, 32_000, 64_000, 128_000};
    static final int AQUECIMENTO = 3;              // execuções descartadas antes de cada medição

    /** Inserção: cada elemento é deslocado para a esquerda até o lugar certo. Pior e caso médio O(n²). */
    static void insercao(int[] v) {
        for (int i = 1; i < v.length; i++) {
            int chave = v[i];
            int j = i - 1;
            while (j >= 0 && v[j] > chave) {
                v[j + 1] = v[j];
                j--;
            }
            v[j + 1] = chave;
        }
    }

    /** Intercalação (merge sort) de cima para baixo. O(n log n) em todos os casos; usa O(n) de memória extra. */
    static void intercalacao(int[] v) {
        int[] aux = new int[v.length];
        intercalacao(v, aux, 0, v.length);
    }

    private static void intercalacao(int[] v, int[] aux, int ini, int fim) {
        if (fim - ini < 2) return;
        int meio = (ini + fim) >>> 1;
        intercalacao(v, aux, ini, meio);
        intercalacao(v, aux, meio, fim);
        int i = ini, j = meio, k = ini;
        while (i < meio && j < fim) aux[k++] = v[i] <= v[j] ? v[i++] : v[j++];
        while (i < meio) aux[k++] = v[i++];
        while (j < fim) aux[k++] = v[j++];
        System.arraycopy(aux, ini, v, ini, fim - ini);
    }

    interface Algoritmo { void ordenar(int[] v); }

    static double medirMs(Algoritmo a, int[] original) {
        int[] v = original.clone();
        long t0 = System.nanoTime();
        a.ordenar(v);
        long t1 = System.nanoTime();
        for (int i = 1; i < v.length; i++) {
            if (v[i - 1] > v[i]) throw new IllegalStateException("vetor não ficou ordenado");
        }
        return (t1 - t0) / 1_000_000.0;
    }

    static double mediana(double[] x) {
        double[] c = x.clone();
        Arrays.sort(c);
        int m = c.length / 2;
        return c.length % 2 == 1 ? c[m] : (c[m - 1] + c[m]) / 2;
    }

    public static void main(String[] args) {
        int execucoes = args.length > 0 ? Integer.parseInt(args[0]) : 5;
        System.out.println("# java=" + System.getProperty("java.version")
                + " vm=" + System.getProperty("java.vm.name")
                + " so=" + System.getProperty("os.name") + " " + System.getProperty("os.arch")
                + " nucleos=" + Runtime.getRuntime().availableProcessors()
                + " memoria_max_mb=" + Runtime.getRuntime().maxMemory() / (1024 * 1024)
                + " execucoes=" + execucoes + " aquecimento=" + AQUECIMENTO + " semente=" + SEMENTE);
        System.out.println("algoritmo,n,mediana_ms,min_ms,max_ms");
        String[] nomes = {"insercao", "intercalacao"};
        Algoritmo[] algoritmos = {Ordenacao::insercao, Ordenacao::intercalacao};
        // aquecimento global: deixa o compilador JIT otimizar os dois métodos antes de qualquer medição,
        // senão os primeiros tamanhos medem o código ainda interpretado
        int[] treino = new Random(SEMENTE).ints(8_000).toArray();
        for (int w = 0; w < 30; w++) for (Algoritmo a : algoritmos) medirMs(a, treino);
        for (int n : TAMANHOS) {
            int[] dados = new Random(SEMENTE + n).ints(n).toArray();
            for (int a = 0; a < algoritmos.length; a++) {
                for (int w = 0; w < AQUECIMENTO; w++) medirMs(algoritmos[a], dados);
                double[] t = new double[execucoes];
                for (int e = 0; e < execucoes; e++) t[e] = medirMs(algoritmos[a], dados);
                double min = Arrays.stream(t).min().orElse(0), max = Arrays.stream(t).max().orElse(0);
                System.out.printf(java.util.Locale.ROOT, "%s,%d,%.3f,%.3f,%.3f%n", nomes[a], n, mediana(t), min, max);
            }
        }
    }
}
