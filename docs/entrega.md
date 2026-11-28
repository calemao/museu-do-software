# Guia de entrega

Tudo o que falta fazer até a apresentação, com os comandos e as mensagens prontas. Situação em 28/11/2026.

Prazos: ponto de controle em **03/12/2026**, entrega em **05/12/2026 às 23h59**, apresentação em **07/12/2026**.

## 1. Sequência de verificação no Windows

Os resultados de testes deste repositório foram obtidos assim: a API no Windows de Christian Amsberg Janner (28/11, antes da última mudança na busca); o front-end, a responsividade, o PWA, a acessibilidade e as migrações em PostgreSQL em um ambiente Linux em nuvem da ferramenta de IA usada no desenvolvimento ([declaracao-uso-ia.md](declaracao-uso-ia.md)). Repita no Windows, nesta ordem, a partir da raiz do repositório:

```powershell
# 0. backup do banco (API parada)
powershell -ExecutionPolicy Bypass -File .\scripts\backup-banco.ps1

# 1. testes da API, com cobertura (inclui a mudança da busca com HashSet)
powershell -ExecutionPolicy Bypass -File .\scripts\verificar.ps1 -Cobertura
#    esperado: Tests run: 42, Failures: 0 e as linhas "Cobertura de linhas" e "Cobertura de desvios"

# 2. front-end: dependências, testes e build
cd app; npm install; npx ng test --watch=false; npx ng build; cd ..
#    esperado: 24 testes aprovados; build sem avisos

# 3. em outro terminal: API
cd api; mvn spring-boot:run

# 4. em outro terminal: app de produção com proxy para a API
python scripts\servir-pwa.py --porta 4300 --api http://localhost:8080

# 5. em outro terminal: verificações com Playwright (uma vez: pip install playwright; python -m playwright install chromium)
python scripts\testar-pwa.py http://localhost:4300
python scripts\testar-responsividade.py http://localhost:4300
python scripts\auditoria-paginas.py http://localhost:4300
python scripts\gerar_auditoria.py auditoria-paginas.json

# 6. acessibilidade (uma vez: npm install --prefix scripts\.axe axe-core)
python scripts\auditar-acessibilidade.py http://localhost:4300 scripts\.axe\node_modules\axe-core\axe.min.js

# 7. integração ponta a ponta (com o app em desenvolvimento na 4200: cd app; npm start)
powershell -ExecutionPolicy Bypass -File .\scripts\verificar-integracao.ps1

# 8. banco, com a API parada (somente leitura)
powershell -ExecutionPolicy Bypass -File .\scripts\verificar-integracao.ps1 -Banco

# 9. migrações em PostgreSQL embutido (uma vez: npm install --prefix scripts\.pglite @electric-sql/pglite)
node scripts\validar-migracoes-postgres.mjs
```

Depois de rodar, registre em `docs/testes.md` (seção 1) a data e o resultado de cada item, inclusive o percentual de cobertura do passo 1. O passo 5 regenera `docs/auditoria-verbetes.md` com as imagens reais.

## 2. Backup e restauração do banco

O banco local fica em `api/data` (H2 em arquivo). **Em 28/11/2026 não havia backup válido**: as duas pastas de backup existentes em `C:\Dev\Projetos\_backup` estavam vazias, porque a cópia foi tentada com a API rodando (o Windows bloqueia o arquivo). Elas foram renomeadas com o sufixo `-VAZIO-banco-em-uso` para não serem confundidas com backups.

```powershell
# backup (pare a API antes; o script recusa se o arquivo estiver em uso)
powershell -ExecutionPolicy Bypass -File .\scripts\backup-banco.ps1
# resultado: C:\Dev\Projetos\_backup\museu-api-data-AAAAMMDD-HHMMSS, com o SHA-256 conferido

# restauração (guarda antes uma cópia do banco atual e pede confirmação)
powershell -ExecutionPolicy Bypass -File .\scripts\backup-banco.ps1 -Restaurar C:\Dev\Projetos\_backup\museu-api-data-AAAAMMDD-HHMMSS
```

Restauração manual, se preferir: pare a API, renomeie `api\data` para `api\data-antes-da-restauracao` e copie a pasta do backup para `api\data`. Ao subir, o Flyway confere as migrações e não apaga dados.

Faça um backup antes da apresentação e outro depois dela (as interações da apresentação também ficam no banco).

## 3. Teste do PWA no celular (HTTPS)

O service worker só funciona em HTTPS ou em `localhost`. Pelo endereço da rede local (`http://192.168.x.x`), o celular mostra o layout, mas não instala o app nem guarda páginas para uso sem internet.

**Atenção:** um túnel HTTPS deixa o museu acessível pela internet enquanto estiver aberto. Abra só durante o teste, não compartilhe o endereço e feche o túnel (Ctrl+C) ao terminar. Nenhum túnel foi aberto durante a preparação desta entrega.

```powershell
# 1. build de produção
cd app; npx ng build; cd ..

# 2. API (terminal 1) e app com proxy (terminal 2)
cd api; mvn spring-boot:run
python scripts\servir-pwa.py --porta 4300 --api http://localhost:8080

# 3. túnel HTTPS temporário (terminal 3) — escolha um
cloudflared tunnel --url http://localhost:4300
#   (instalar: winget install --id Cloudflare.cloudflared)
ngrok http 4300
#   (exige conta gratuita e "ngrok config add-authtoken <token>")
```

4. Abra no celular o endereço `https://...` mostrado pelo túnel e visite três verbetes.
5. Instale: Android/Chrome (menu Mais → "Instalar o aplicativo") ou iPhone/Safari (Compartilhar → "Adicionar à Tela de Início").
6. Ligue o modo avião, abra o app pelo ícone, reabra os três verbetes (devem abrir) e um quarto nunca visitado (deve aparecer a mensagem de sem conexão). Desligue o modo avião (deve aparecer "Conexão restabelecida").
7. Aviso de nova versão: no computador, `python scripts\testar-pwa.py http://localhost:4300 --atualizacao` gera uma versão de teste; reabra o app no celular e confira o aviso "Há uma versão nova do museu". Depois, `cd app; npx ng build` volta à versão normal.
8. Registre tudo na ficha de `docs/testes.md`, seção 6, e atualize o slide 10 da apresentação.

## 4. Validação com PostgreSQL

Já validado: as migrações rodam num PostgreSQL embutido (`scripts/validar-migracoes-postgres.mjs`). Falta subir a API com o perfil `postgres`, que testa o mapeamento do JPA e a conexão. Use sempre um banco **descartável**, nunca um banco com dados reais.

Com Docker:

```powershell
docker run --name museu-pg-teste -e POSTGRES_DB=museu -e POSTGRES_USER=museu -e POSTGRES_PASSWORD=museu -p 5432:5432 -d postgres:16
$env:MUSEU_DB_URL = "jdbc:postgresql://localhost:5432/museu"
$env:MUSEU_DB_USER = "museu"
$env:MUSEU_DB_PASSWORD = "museu"
cd api; mvn spring-boot:run "-Dspring-boot.run.profiles=postgres"
# em outro terminal
curl http://localhost:8080/api/eventos
# ao terminar: Ctrl+C na API e depois
docker rm -f museu-pg-teste
```

Sem Docker: instale o PostgreSQL, crie um banco vazio `museu` com um usuário próprio e use as mesmas variáveis. O H2 local (`api/data`) não é tocado nesse teste.

Esperado: o Flyway aplica V1 a V5 e as duas repetíveis, o Hibernate valida as tabelas (`ddl-auto: validate`) e `/api/eventos` devolve os 71 eventos.

## 5. Acesso do professor ao repositório privado

O repositório é `github.com/calemao/museu-do-software`. Nenhuma permissão foi alterada. Para dar acesso:

1. No GitHub, abra o repositório → **Settings** → **Collaborators** (ou **Collaborators and teams**).
2. **Add people** → digite o usuário ou e-mail do professor → escolha o papel **Read** (só leitura basta para avaliar).
3. O professor recebe um convite por e-mail e precisa aceitá-lo. Confirme na mesma tela se o convite aparece como aceito.
4. Antes do prazo, envie os commits locais: `git push origin main` (ainda não feito; há commits locais à frente do remoto).

Antes de enviar, confira que não há segredos no repositório (`git ls-files | Select-String ".env"` não deve listar nada; o `.gitignore` já ignora `.env`, `*.key` e `*.pem`).

## 6. Hospedagem com HTTPS (avaliação, nada publicado)

Para o professor testar sem o seu computador ligado, o museu precisa de um endereço HTTPS público. Alternativas, da mais simples à mais completa:

| Opção | Front-end | API | Banco | Observações |
| --- | --- | --- | --- | --- |
| Túnel temporário | `servir-pwa.py` no seu computador | No seu computador | H2 local | Só enquanto o computador estiver ligado; bom para a apresentação e para o teste no celular |
| Serviços gerenciados | Hospedagem de site estático com fallback de SPA (ex.: Cloudflare Pages, Netlify, Vercel) | Serviço de contêiner ou de aplicações Java (ex.: Render, Railway, Fly.io) | PostgreSQL gerenciado (ex.: Neon, Supabase) com o perfil `postgres` | Front e API em domínios diferentes: o CORS da API já aceita qualquer origem em `/api/**`, mas o app hoje chama `/api` no mesmo endereço, então seria preciso configurar a URL da API no build ou um *rewrite* `/api/*` no serviço do front |
| Servidor próprio (VPS) | Nginx servindo `app/dist/app/browser` com HTTPS (Let's Encrypt) | `java -jar` da API atrás do mesmo Nginx (`/api` → 8080) | PostgreSQL no mesmo servidor | Mesmo endereço para tudo, sem mudar o app; dá mais trabalho de manutenção |

Cuidados: serviços gratuitos costumam ter disco temporário, então o H2 em arquivo perderia as interações a cada reinício; por isso a opção gerenciada pede PostgreSQL. Planos e limites gratuitos mudam com frequência: confira as condições atuais antes de escolher. Publicar só com a sua autorização e depois de confirmar as licenças das imagens para uso público (`docs/licencas-imagens.md`).

## 7. Mensagens para os professores

### 7.1 Construção de Software II: React Native ou PWA

> **Assunto:** Projeto Integrador 2026/2 — dúvida sobre o requisito de aplicativo móvel
>
> Professor(a), boa tarde.
>
> No Projeto Integrador da nossa equipe (Museu do Software, Abordagem 1, eixo Software; integrantes Christian Amsberg Janner, Lucca Lopes Araújo e Lucas Valadares), a API foi feita em Java 21 com Spring Boot e grava cada interação do visitante com data e hora, tipo de evento, tela e sessão, como pede o documento.
>
> O front-end foi feito em Angular com TypeScript, responsivo e instalável no celular como aplicativo (PWA), consumindo a mesma API. Ele funciona no Android e no iPhone, abre sem internet as páginas já visitadas e usa estado reativo (signals), com tratamento de carregamento e erro em todas as telas. No documento, relacionamos esses recursos aos hooks do React (useState, useEffect, useMemo).
>
> O documento da disciplina menciona React Native com TypeScript. A versão PWA em Angular atende ao requisito, ou é obrigatório entregar também um aplicativo em React Native? Se for obrigatório, faremos um aplicativo Expo enxuto consumindo a mesma API.
>
> Obrigado,
> Christian Amsberg Janner, Lucca Lopes Araújo e Lucas Valadares

### 7.2 "Respostas e progresso nos desafios"

> Professor(a), o documento do PI pede que a API grave as interações do visitante, incluindo "respostas e progresso nos desafios". Como o nosso projeto é da Abordagem 1 (Museu Web Responsivo), sem jogos nem desafios, a API registra os períodos, eixos, verbetes, personagens, tecnologias, percursos e buscas acessados, com data e hora, tipo de evento, tela e sessão, e mostra as estatísticas numa página de uso. Esse registro de navegação atende ao requisito no caso do museu web, ou o(a) senhor(a) espera algum tipo de desafio ou progresso também nessa abordagem?

### 7.3 Subdivisão do eixo Software

> Professor(a), o documento do PI define quatro eixos temáticos (Segurança da Computação, Hardware, Software e Inteligência Artificial), e o nosso projeto trata do eixo Software. Para organizar o acervo, dividimos esse eixo em quatro categorias próprias: Fundamentos e linguagens, Sistemas e plataformas, Sociedade e mercado, e Contexto de hardware. Essa subdivisão é uma proposta da equipe e não aparece no documento. Podemos mantê-la, ou o(a) senhor(a) prefere outra organização? Além disso, o requisito 3.1.2 pede que o sistema apresente informações relacionadas aos quatro eixos. Como cada grupo fica com um eixo, entendemos que basta tratar o eixo Software, citando os outros eixos só quando o verbete depende deles (por exemplo, o contexto de hardware). Esse entendimento está correto?

## 8. Se o React Native for exigido: proposta enxuta

Aplicativo Expo com TypeScript, em uma pasta `mobile/`, consumindo a API existente. Nenhuma regra de negócio é duplicada: o app só lê `/api/**` e envia `/api/sessoes` e `/api/interacoes`.

| Item | Proposta |
| --- | --- |
| Telas | Início (períodos), Período (lista de eventos), Verbete (resumo, texto ampliado sem os interativos, fontes) e Busca |
| Hooks | `useState` para filtros e busca; `useEffect` para carregar dados e registrar `ABRIR_TELA`/`ABRIR_EVENTO`; hook próprio `useApi(url)` com carregamento e erro; `useMemo` para ordenar pela `chaveCronologica` |
| Navegação | Expo Router (abas e pilha) |
| Interações | Mesmo contrato do Angular: cria a sessão na primeira ação e envia cada interação, ignorando falhas |
| API | Endereço configurável (`EXPO_PUBLIC_API_URL`); no celular, o IP do computador na rede local ou o endereço do túnel |
| Fora do escopo | Interativos, instalação PWA, modo sem internet, temas |
| Esforço estimado | 2 a 3 dias de trabalho, aproveitando a API pronta |

Não foi implementado: depende da resposta do professor.

## 9. Riscos para a entrega

| Risco | Impacto | O que fazer |
| --- | --- | --- |
| O professor exigir React Native | Alto: entregável a mais em poucos dias | Enviar a mensagem 7.1 até 30/11; se exigido, seguir a proposta da seção 8 |
| Testes da API não repetidos depois da mudança na busca | Médio | Rodar o passo 1 da seção 1 antes do ponto de controle |
| Sem backup válido do banco | Médio | Rodar `backup-banco.ps1` com a API parada |
| PWA não testado em celular real | Médio: a apresentação não pode afirmar que funciona no celular | Fazer o teste da seção 3 e registrar |
| Fotos externas não carregarem na apresentação | Baixo a médio | Visitar antes as páginas da demonstração; plano B com os slides (`entregas/apresentacao/roteiro.md`) |
| Protótipo de IHC não registrado | Médio na avaliação de IHC | Anexar esboços, se existirem; caso contrário, assumir a lacuna (já documentada em `ihc.md`) |
| Personas sem pesquisa própria | Médio na avaliação de Empreendedorismo | Fazer ao menos 3 entrevistas com o roteiro pronto |
| Nome do professor em branco nos documentos | Baixo | Preencher "Professor(a) da disciplina: [preencher]" em `entregas/teste-de-software/testes-de-unidade.md` e `entregas/analise-algoritmos/relatorio-tecnico.md` (e, por consequência, nos .docx e .pdf gerados) e regenerar |
| Uso de IA não declarado | Médio a alto, conforme a regra de cada professor | Revisar e adaptar `docs/declaracao-uso-ia.md`; perguntar aos professores se e como a declaração deve ser anexada |
| Divisão das falas não definida | Médio na apresentação | Preencher a coluna "Quem fala" do roteiro e ensaiar com os três integrantes |
| Commits não enviados ao GitHub | Alto se esquecer | `git push origin main` antes de 05/12 |

## 10. Checklist por prazo

| Prazo | Ação | Prioridade | Responsável |
| --- | --- | --- | --- |
| Até 30/11 | Enviar as mensagens 7.1, 7.2 e 7.3 aos professores | Alta | Equipe |
| Até 30/11 | Perguntar aos professores sobre a declaração de uso de IA (`docs/declaracao-uso-ia.md`) | Alta | Equipe |
| Até 03/12 | Backup do banco (seção 2) | Alta | Equipe |
| Até 03/12 | Sequência de verificação no Windows (seção 1), incluindo cobertura | Alta | Equipe |
| Até 03/12 | Registrar resultados e cobertura em `docs/testes.md` | Alta | Equipe |
| Até 03/12 | Teste do PWA no celular com túnel HTTPS (seção 3) | Alta | Equipe |
| Até 03/12 | Validação da API com PostgreSQL descartável (seção 4) | Média | Equipe |
| Até 05/12 | Preencher o nome dos professores e regenerar os PDFs (`python entregas/gerar_documentos.py`) | Alta | Equipe |
| Até 05/12 | Teste de usabilidade com 3 a 5 pessoas (`docs/pesquisa/teste-usabilidade.md`) | Média | Equipe |
| Até 05/12 | Entrevistas para personas e BMC (`docs/pesquisa/`) | Média | Equipe |
| Até 05/12 | Verificação com leitor de tela (`docs/pesquisa/leitor-de-tela.md`) | Média | Equipe |
| Até 05/12 | Se exigido, app Expo enxuto (seção 8) | Alta, se exigido | Equipe |
| Até 05/12 | Dar acesso de leitura ao professor e `git push origin main` (seção 5) | Alta | Equipe |
| Até 05/12 | Entregar os PDFs de Teste de Software e de APA | Alta | Equipe |
| Até 05/12 | Revisar a declaração de uso de IA e anexá-la conforme a orientação recebida | Alta | Equipe |
| Até 07/12 | Atualizar os slides 11 (PWA, celular) e 12 (número real de testes da API) | Média | Equipe |
| Até 07/12 | Definir quem fala em cada slide (coluna do roteiro) e ensaiar a demonstração das interações gravadas (`/uso`) | Alta | Equipe |
| Até 07/12 | Ensaiar a apresentação com o roteiro (`entregas/apresentacao/roteiro.md`) | Alta | Equipe |
| 07/12 | Backup do banco antes e depois da apresentação | Média | Equipe |
| Após respostas | Ajustar escopo e documentação conforme as respostas dos professores | Alta | Equipe e professores |
