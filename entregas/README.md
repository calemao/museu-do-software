# Entregas acadêmicas

Documentos de entrega das disciplinas do Projeto Integrador 2026/2. Cada pasta tem o texto-fonte em Markdown, a versão editável (DOCX) e o PDF.

| Pasta | Disciplina | Conteúdo |
| --- | --- | --- |
| [teste-de-software/](teste-de-software/) | Teste de Software | Dois testes de unidade da API (`InteracaoServiceTest`), com código completo, explicação e evidência real de execução |
| [analise-algoritmos/](analise-algoritmos/) | Análise e Projeto de Algoritmos | Relatório técnico "A Evolução da Computação e seus Impactos na Complexidade de Algoritmos", com experimento medido de ordenação |
| [apresentacao/](apresentacao/) | Todas (apresentação de 07/12/2026) | Slides (PPTX e PDF) e roteiro de apresentação e demonstração |

Antes de entregar, preencha os campos marcados como **[preencher]** (nome do professor) na folha de rosto de cada documento.

## Como gerar de novo os documentos

Depois de editar um arquivo `.md`:

```text
python entregas/gerar_documentos.py
```

Requisitos: Python 3 com `python-docx`, pandoc e LibreOffice (o comando `soffice` precisa estar no PATH). O script aplica a formatação (Arial 12, espaçamento 1,5, margens de 3 cm e 2 cm, numeração no canto superior direito), gera o DOCX e exporta o PDF com o sumário atualizado. Também é possível editar direto o DOCX no Word e exportar o PDF por ele.
