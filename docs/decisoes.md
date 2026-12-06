# Registro de decisões

| Data | Decisão |
| --- | --- |
| 27/11/2026 | Abordagem 1 (museu web responsivo), eixo Software, cinco períodos. |
| 27/11/2026 | Front end: Expo (React Native + TypeScript, web-first). *Substituída: ver a decisão de front-end em Angular abaixo.* |
| 27/11/2026 | Back end: Java 21 + Spring Boot (API REST). |
| 27/11/2026 | Banco: H2 em arquivo, com perfil PostgreSQL. |
| 27/11/2026 | Nome do projeto e do repositório: museu-do-software. |
| 27/11/2026 | Repositório privado até a entrega. |
| 27/11/2026 | O campo `evento.tipo` passa a se chamar `categoria`, com lista fechada de valores. |
| 27/11/2026 | Personagem usa o campo `tipo` (PESSOA ou ORGANIZACAO), sem herança de classes no PI. |
| 27/11/2026 | Interações com tipos de evento e tipos de alvo fixos; rota `/api/estatisticas` incluída. |
| 27/11/2026 | Entrega em camadas: mínimo até 03/12, meta até 05/12. A planilha de pesquisa é a fonte única do conteúdo. |
| 27/11/2026 | Lista fechada de `categoria` (TEORIA, LINGUAGEM, FERRAMENTA, SISTEMA_OPERACIONAL, PLATAFORMA, SISTEMA, PRODUTO, LEGISLACAO, INSTITUICAO, HARDWARE), derivada da coluna "Tipo" da planilha e protegida por CHECK na migração V2. |
| 27/11/2026 | Quatro eixos propostos, derivados da categoria: Fundamentos e linguagens, Sistemas e plataformas, Sociedade e mercado, Contexto de hardware. **Proposta nossa, a confirmar com o professor** (o PDF não define os eixos do museu). |
| 27/11/2026 | Seed gerado por `scripts/gerar_seed.py` a partir de `conteudo/*.txt` (exportação da planilha) para a migração V3. A planilha continua sendo a fonte única; a coluna "Observação" (nota interna de verificação) não vai para o banco. Relações marcadas como "proposta pelo projeto" ficam de fora até serem confirmadas. |
| 28/11/2026 (registro) | Front-end implementado em **Angular** (componentes standalone, signals, TypeScript), no lugar do Expo previsto em 27/11: é a stack que a equipe domina e permitiu entregar o museu completo no prazo. A API não mudou. |
| 28/11/2026 | Versão para celular como **PWA** do mesmo app Angular (instalável, com cache para uso sem internet), em vez de um app React Native separado. Alternativas e limites em `docs/mobile-pwa.md`. |
| 28/11/2026 | O PDF de Construção de Software II pede React Native e avalia hooks. A equivalência com Angular está em `docs/paradigmas-programacao.md`. Resolvido em 03/12/2026 (ver abaixo); se fosse exigido, um app Expo poderia consumir a mesma API. |
| 28/11/2026 | Sem promessa de offline completo: ficam disponíveis a interface e as páginas já visitadas. Busca, registro de interações e fotos de outros sites dependem de internet. |
| 28/11/2026 | Seção 3.4 do PDF (integração e padronização entre grupos) fora do escopo por decisão da equipe: a documentação cobre só o próprio produto, sem padronização com os outros grupos. |
| 28/11/2026 | Documentação técnica e acadêmica em `docs/` (arquitetura, testes, IHC, análise de algoritmos, paradigmas, BMC, identidade visual, personas, mobile/PWA), com índice em `docs/README.md`. |
| 28/11/2026 | Busca: a verificação "já encontrado" passou de lista para conjunto (`HashSet`), de O(n·k) para O(n). Detalhes em `docs/analise-algoritmos.md`. |
| 28/11/2026 | Entregas acadêmicas em `entregas/`, com texto-fonte em Markdown, DOCX editável e PDF gerados por `scripts/gerar_documentos.py` (formatação baseada na ABNT). |
| 28/11/2026 | Revisão de acessibilidade com axe-core: contraste do período Primórdios no tema claro corrigido (`#7f5f33`) e nomes acessíveis alinhados ao texto visível (WCAG 2.5.3). |
| 28/11/2026 | Personas e BMC mantidos como hipóteses; materiais de pesquisa em `docs/pesquisa/` para validar depois. Nenhuma oportunidade de fomento aberta e compatível encontrada na consulta de 28/11/2026. |
| 28/11/2026 | Perfil Maven `cobertura` (JaCoCo 0.8.14) e validação das migrações em PostgreSQL embutido (`scripts/validar-migracoes-postgres.mjs`). |
| 03/12/2026 | Arquitetura **Angular + PWA** no lugar de React Native autorizada pela professora líder do PI, Carmen Cecilia Centeno da Silva, e pelo professor de Construção de Software II, Jonatas Edward Dias De Oliveira. Não haverá app Expo. Encerra a pendência de 28/11. |
| 03/12/2026 | O uso de ferramentas de IA será mencionado oralmente na apresentação (trecho em `entregas/apresentacao/roteiro.md`); os professores não pediram declaração formal. |
| 03/12/2026 | Fontes, personagens e tecnologias passam a ser ordenados em Java (ordem alfabética em português, classe `dto/Ordem`), porque a ordem vinda do banco era diferente no H2 e no PostgreSQL. |
| 03/12/2026 | `scripts/servir-pwa.py` atende só `127.0.0.1` por padrão; `--rede` abre para a rede local e `--https` usa certificado local (mkcert). Teste no celular sem túnel público: Android por USB (`adb reverse`), iPhone por HTTPS local. |
| 04/12/2026 | `entregas/` passa a ter uma pasta por disciplina (Construção de Software II, Teste de Software, IHC, Análise e Projeto de Algoritmos, Paradigmas, Empreendedorismo e apresentação). Os geradores saem de `entregas/` e vão para `scripts/` (`gerar_documentos.py`, `gerar-slides.js`, `gerar-empreendedorismo.js`, `gerar_marca.py`); o índice `entregas/README.md` foi removido. |
| 04/12/2026 | `docs/paradigmas.md` passa a se chamar `docs/paradigmas-programacao.md` e é reorganizado pelos 10 critérios da disciplina. |
| 04/12/2026 | Dados de mercado das personas atualizados para as edições mais recentes: TIC Domicílios 2025 (Cetic.br) e Censo da Educação Superior 2025 (Inep, divulgado em 26/11/2026). |
| 04/12/2026 | Professores identificados nos documentos de entrega: Jonatas Edward Dias De Oliveira (Construção de Software II e IHC), Reinaldo de Souza Junior (Teste de Software), Carmen Cecilia Centeno da Silva (Análise e Projeto de Algoritmos e liderança do PI), Allan da Silva Braga (Paradigmas) e Wellington Ribeiro Lopes (Empreendedorismo). |
| 05/12/2026 | Documentos acadêmicos padronizados pela ABNT: apresentação pela NBR 14724:2024 (capa, folha de rosto com professor da disciplina e professora líder do PI, resumo e abstract, listas, sumário, numeração a partir da Introdução, margens 3/3/2/2 cm), citações pela NBR 10520:2023, referências pela NBR 6023:2025, numeração progressiva pela NBR 6024:2012, sumário pela NBR 6027:2012, resumo pela NBR 6028:2021, relatório técnico pela estrutura da NBR 10719 e tabelas pelas Normas de Apresentação Tabular do IBGE. Manual da marca, BMC, persona, slides, roteiro, README e documentação da API mantêm formato próprio. Filtro `scripts/abnt.lua` faz a numeração de figuras, quadros e tabelas. |
| 05/12/2026 | Repositório reorganizado para publicação: os scripts em Python foram reescritos em Node.js (geração das migrações, conversão da planilha, licenças das imagens, servidor da PWA, testes com Playwright, acessibilidade e comparação H2 × PostgreSQL), com saída conferida byte a byte contra a versão anterior; geradores de uso único (documentos ABNT, roteiro, marca, ícones, auditoria das páginas e montagem do pacote) foram retirados, com os resultados preservados. A cópia `entregas/ENTREGA_FINAL/` saiu do repositório, porque repetia as pastas das disciplinas; o pacote entregue ficou na pasta compartilhada da turma. `docs/entrega.md` (guia interno até a entrega) foi retirado. Ferramentas instaladas com `npm install --prefix scripts`. |
