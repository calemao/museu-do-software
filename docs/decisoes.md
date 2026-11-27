# Registro de decisões

| Data | Decisão |
| --- | --- |
| 27/11/2026 | Abordagem 1 (museu web responsivo), eixo Software, cinco períodos. |
| 27/11/2026 | Front end: Expo (React Native + TypeScript, web-first). |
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
