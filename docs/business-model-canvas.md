# Business Model Canvas

Modelo de negócio do Museu do Software, nos nove blocos do Business Model Canvas (Osterwalder e Pigneur). É uma **proposta de projeto acadêmico**: nenhum dos blocos foi validado com clientes ou parceiros, e não há receita nem custo real além do tempo de desenvolvimento. Os valores e parcerias citados são hipóteses a testar.

## Quadro

```text
┌──────────────────┬──────────────────┬──────────────────┬──────────────────┬──────────────────┐
│ 8. PARCERIAS     │ 7. ATIVIDADES    │ 2. PROPOSTA DE   │ 4. RELACIONA-    │ 1. SEGMENTOS DE  │
│    PRINCIPAIS    │    PRINCIPAIS    │    VALOR         │    MENTO         │    CLIENTES      │
│                  │                  │                  │                  │                  │
│ Faculdades e     │ Pesquisa e       │ A história do    │ Autoatendimento  │ Estudantes de    │
│ escolas técnicas │ verificação de   │ software contada │ (navegação livre)│ computação       │
│ Professores      │ fontes           │ com fontes, em   │ Percursos para   │ Professores de   │
│ Acervos abertos  │ Curadoria e      │ português, com   │ aulas            │ computação e     │
│ (Wikimedia)      │ redação          │ o Brasil em      │ Canal de         │ história         │
│ Associações do   │ Desenvolvimento  │ destaque e       │ sugestões e      │ Visitantes       │
│ setor (ex.: SBC, │ e manutenção     │ interativos que  │ correções        │ curiosos         │
│ ABES)            │                  │ explicam         │                  │ Instituições de  │
│                  ├──────────────────┤                  ├──────────────────┤ ensino (B2B)     │
│                  │ 6. RECURSOS      │ Funciona no      │ 3. CANAIS        │                  │
│                  │    PRINCIPAIS    │ celular e pode   │                  │                  │
│                  │                  │ ser instalado    │ Site / PWA       │                  │
│                  │ Acervo e         │ como app         │ Sala de aula     │                  │
│                  │ planilha de      │                  │ (projetor)       │                  │
│                  │ pesquisa         │                  │ Redes de         │                  │
│                  │ Plataforma (API  │                  │ professores e    │                  │
│                  │ + app)           │                  │ eventos acadêmi- │                  │
│                  │ Conhecimento     │                  │ cos              │                  │
│                  │ histórico        │                  │                  │                  │
├──────────────────┴──────────────────┴────────┬─────────┴──────────────────┴──────────────────┤
│ 9. ESTRUTURA DE CUSTOS                       │ 5. FONTES DE RECEITA                          │
│                                              │                                               │
│ Hospedagem com HTTPS e domínio               │ Gratuito para o visitante                     │
│ Horas de pesquisa e curadoria                │ Licenças institucionais (percursos e          │
│ Manutenção do software                       │ relatórios de uso para escolas)               │
│ Revisão de licenças de imagem                │ Patrocínio cultural ou editais de fomento     │
└──────────────────────────────────────────────┴───────────────────────────────────────────────┘
```

## Os nove blocos

### 1. Segmentos de clientes

- **Estudantes de computação** (técnico e graduação): usuários principais e gratuitos.
- **Professores** de computação e de história da tecnologia: usam o museu em aula.
- **Visitantes curiosos**: público geral interessado em tecnologia.
- **Instituições de ensino**: possível cliente pagante (B2B), interessado em material didático e em dados de uso.

Detalhes e personas em [personas.md](personas.md).

### 2. Proposta de valor

- História do software **com fontes verificáveis** em cada verbete, em português.
- **Contribuições brasileiras** lado a lado com os marcos internacionais (52 dos 71 verbetes têm destaque brasileiro).
- **Interativos** que mostram como as coisas funcionam (máquina de Turing, JVM, Pix, atenção em modelos de linguagem).
- **Percursos guiados** prontos para aula.
- Funciona bem no **celular**, pode ser **instalado** como aplicativo e abre sem internet as páginas já visitadas.

### 3. Canais

- O próprio site, instalável como app (PWA), sem depender de lojas de aplicativos.
- Sala de aula, com o museu projetado pelo professor.
- Indicação entre professores, eventos acadêmicos e redes das instituições parceiras.

### 4. Relacionamento com clientes

- Autoatendimento: navegação livre, busca e percursos.
- Comunidade: canal para sugerir verbetes e apontar correções (proposta; ainda não implementado).
- Para instituições: relatórios de uso a partir do registro anônimo de interações (`/api/estatisticas`).

### 5. Fontes de receita

Hipóteses, em ordem de viabilidade:

1. Gratuito para o visitante, mantido por **editais de fomento à cultura e à educação** ou **patrocínio** de empresas do setor.
2. **Licença institucional** para escolas: percursos personalizados e relatórios de uso.
3. Nenhuma das fontes foi testada.

### 6. Recursos principais

- O acervo: planilha de pesquisa, textos ampliados, 84 imagens com licença registrada, fontes.
- A plataforma: API Spring Boot, app Angular/PWA e scripts de geração.
- Conhecimento de história da computação e de curadoria.

### 7. Atividades principais

- Pesquisar, verificar e registrar fontes; conferir licenças de imagem.
- Escrever e revisar verbetes.
- Desenvolver e manter a plataforma; publicar novas versões (o PWA avisa o visitante).

### 8. Parcerias principais

- Faculdades e escolas técnicas (validação do conteúdo e público).
- Acervos abertos, como o Wikimedia Commons (imagens com licença livre).
- Associações do setor, como a Sociedade Brasileira de Computação (SBC) e a ABES, como possíveis apoiadoras. Nenhuma parceria foi firmada.

### 9. Estrutura de custos

- Hospedagem com HTTPS e domínio (obrigatórios para o PWA).
- Horas de pesquisa e curadoria (o maior custo).
- Manutenção do software e atualização de dependências.
- Revisão periódica de licenças de imagem.

## Próximos passos para validar

1. Entrevistar três professores sobre o uso em aula (bloco 1 e 2).
2. Medir uso real pelo `/api/estatisticas` durante a apresentação (bloco 4).
3. Levantar editais culturais e educacionais aplicáveis (bloco 5).
