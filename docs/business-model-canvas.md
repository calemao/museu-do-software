# Business Model Canvas

Modelo de negócio do Museu do Software, nos nove blocos do Business Model Canvas (Osterwalder e Pigneur). É uma **proposta de projeto acadêmico**: nenhum dos blocos foi validado com clientes ou parceiros, e não há receita nem custo real além do tempo de desenvolvimento. Os valores e parcerias citados são hipóteses a testar.

> Versão visual editável: `entregas/empreendedorismo/bmc.pptx` (e `bmc.pdf`). Análise de coerência e de viabilidade em `entregas/empreendedorismo/empreendedorismo.pdf`.

> Roteiro de entrevistas por bloco revisado em 03/12/2026 ([pesquisa/entrevistas-bmc.md](pesquisa/entrevistas-bmc.md)). Nenhuma entrevista foi aplicada até essa data; os nove blocos continuam sendo hipóteses.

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

## Situação de validação de cada bloco

Revisão de 28/11/2026. "Validado" exige evidência externa (entrevista, contrato, resposta de edital); nenhum bloco atende a esse critério.

| Bloco | Situação | O que existe | O que falta para validar |
| --- | --- | --- | --- |
| 1. Segmentos de clientes | Hipótese | Público definido no escopo do PI; dados nacionais de contexto ([personas.md](personas.md)) | Entrevistas com estudantes, professores e visitantes |
| 2. Proposta de valor | Hipótese, com produto pronto | O museu implementado entrega o que a proposta descreve (71 verbetes com fontes, interativos, PWA) | Confirmar com usuários se isso resolve um problema real |
| 3. Canais | Hipótese | Site instalável; nenhuma divulgação feita | Testar adoção em uma turma |
| 4. Relacionamento | Hipótese parcial | Registro anônimo de uso funcionando (`/api/estatisticas`); canal de sugestões não implementado | Medir uso real na apresentação; implementar canal de contribuições |
| 5. Fontes de receita | Hipótese | Nenhuma receita; nenhuma oportunidade aberta encontrada (ver abaixo) | Conversa com instituições; edital em 2027 |
| 6. Recursos principais | Existente | Acervo, plataforma e scripts no repositório | — (recursos próprios; não dependem de validação externa) |
| 7. Atividades principais | Existente | Curadoria e desenvolvimento feitos no PI | Definir quem mantém o acervo depois da entrega |
| 8. Parcerias | Hipótese | Nenhuma parceria firmada | Contato com SBC, ABES, faculdades |
| 9. Estrutura de custos | Estimativa qualitativa | Custos listados, sem valores | Orçamento de hospedagem e horas de curadoria |

## Levantamento de oportunidades de apoio

Consulta feita em 28/11/2026, em fontes oficiais e na imprensa. **Nenhuma oportunidade aberta e compatível com o projeto foi encontrada nessa data.** As encontradas estão encerradas e servem de referência para o próximo ciclo.

| Oportunidade | Instituição | Objetivo | Requisitos relevantes | Situação em 28/11/2026 | Fonte |
| --- | --- | --- | --- | --- | --- |
| Lei Rouanet (incentivo a projetos culturais) | Ministério da Cultura | Captar patrocínio com incentivo fiscal para projetos culturais | Proposta no Salic por pessoa física ou jurídica, conforme a Instrução Normativa MinC nº 29/2026; aprovação não garante recursos | **Encerrada** para 2026 (prazo terminou em 31/10/2026, sem prorrogação); novo período em 2027 | gov.br/leirouanet; Agência Gov, 04/11/2026 |
| Programa Centelha 3 Goiás | FAPEG, com Finep e CNPq | Transformar ideias inovadoras em empresas, com subvenção e bolsas | Proponente com 18 anos ou mais; empresa sediada em Goiás na contratação | **Encerrada** (resultado final já divulgado, 47 projetos selecionados) | goias.gov.br/fapeg |
| Política Nacional Aldir Blanc (PNAB) 2026, Goiás | Secretaria de Estado da Cultura de Goiás | Fomento a projetos culturais | Proponente do estado de Goiás; inscrição no Sistema Baru | **Encerrada** (inscrições de março a abril de 2026) | goias.gov.br/cultura |
| Chamadas do Ibram | Instituto Brasileiro de Museus | Fomento a museus e memória | Em geral, voltadas a museus cadastrados e instituições | Nenhuma chamada de fomento aberta compatível encontrada | gov.br/museus |

Como o museu é um projeto acadêmico de equipe, sem CNPJ nem cadastro como museu, a maioria das linhas de fomento exigiria antes formalizar um proponente (pessoa jurídica, grupo de pesquisa ou extensão da faculdade). Recomenda-se acompanhar a abertura da Lei Rouanet de 2027, uma eventual quarta edição do Centelha em Goiás e editais internos de extensão da própria faculdade.

## Próximos passos para validar

1. Aplicar o roteiro de [pesquisa/entrevistas-bmc.md](pesquisa/entrevistas-bmc.md) com ao menos três professores ou coordenadores (blocos 1, 2 e 5) e registrar na tabela de validação.
2. Medir o uso real pelo `/api/estatisticas` durante a apresentação (bloco 4).
3. Em 2027, verificar as oportunidades da tabela acima e os editais internos da faculdade (bloco 5).
