# Guia de entrega

O que falta fazer até a apresentação, com os comandos e as mensagens prontas. Situação em 03/12/2026.

Prazos: entrega em **05/12/2026 às 23h59**, apresentação em **07/12/2026**.

Decisões já resolvidas: a professora autorizou a arquitetura Angular + PWA no lugar de React Native (não haverá app Expo); o uso de IA será mencionado oralmente na apresentação (trecho no roteiro), sem declaração formal; o `git push` foi autorizado pela equipe, e a mudança do repositório para público será feita pelo dono do repositório.

## 1. Sequência de verificação no Windows

Em 03/12/2026, a suíte completa foi executada num ambiente Linux em nuvem da ferramenta de IA usada no desenvolvimento ([testes.md](testes.md), seção 1): 48 testes na API, cobertura medida, 28 testes no front-end, responsividade, PWA, acessibilidade e a API sobre PostgreSQL. Repetir no Windows é opcional, mas recomendado antes da apresentação, a partir da raiz do repositório:

```powershell
# 0. backup do banco (API parada)
powershell -ExecutionPolicy Bypass -File .\scripts\backup-banco.ps1

# 1. testes da API, com cobertura
powershell -ExecutionPolicy Bypass -File .\scripts\verificar.ps1 -Cobertura
#    esperado: Tests run: 48, Failures: 0; relatório em api\target\site\jacoco\index.html

# 2. front-end: dependências, testes e build
cd app; npm install; npx ng test --watch=false; npx ng build; cd ..
#    esperado: 28 testes aprovados; build sem avisos

# 3. em outro terminal: API
cd api; mvn spring-boot:run

# 4. em outro terminal: app de produção com proxy para a API
python scripts\servir-pwa.py

# 5. em outro terminal: verificações com Playwright (uma vez: pip install playwright; python -m playwright install chromium)
python scripts\testar-pwa.py http://localhost:4300
python scripts\testar-responsividade.py http://localhost:4300
python scripts\auditoria-paginas.py http://localhost:4300
python scripts\gerar_auditoria.py auditoria-paginas.json

# 6. acessibilidade (uma vez: npm install --prefix scripts\.axe axe-core)
python scripts\auditar-acessibilidade.py http://localhost:4300 scripts\.axe\node_modules\axe-core\axe.min.js
python scripts\revisar-acessibilidade.py http://localhost:4300 scripts\.axe\node_modules\axe-core\axe.min.js

# 7. integração ponta a ponta (com o app em desenvolvimento na 4200: cd app; npm start)
powershell -ExecutionPolicy Bypass -File .\scripts\verificar-integracao.ps1

# 8. banco, com a API parada (somente leitura)
powershell -ExecutionPolicy Bypass -File .\scripts\verificar-integracao.ps1 -Banco
```

Se repetir, registre em `docs/testes.md` (seção 1) a data e o resultado; se algum número mudar, atualize também o slide 12.

## 2. Backup e restauração do banco

O banco local fica em `api/data` (H2 em arquivo). **Até 28/11/2026 não havia backup válido**: as duas pastas de backup existentes em `C:\Dev\Projetos\_backup` estavam vazias, porque a cópia foi tentada com a API rodando (o Windows bloqueia o arquivo). Elas foram renomeadas com o sufixo `-VAZIO-banco-em-uso` para não serem confundidas com backups.

```powershell
# backup (pare a API antes; o script recusa se o arquivo estiver em uso)
powershell -ExecutionPolicy Bypass -File .\scripts\backup-banco.ps1
# resultado: C:\Dev\Projetos\_backup\museu-api-data-AAAAMMDD-HHMMSS, com o SHA-256 conferido

# restauração (guarda antes uma cópia do banco atual e pede confirmação)
powershell -ExecutionPolicy Bypass -File .\scripts\backup-banco.ps1 -Restaurar C:\Dev\Projetos\_backup\museu-api-data-AAAAMMDD-HHMMSS
```

Restauração manual, se preferir: pare a API, renomeie `api\data` para `api\data-antes-da-restauracao` e copie a pasta do backup para `api\data`. Ao subir, o Flyway confere as migrações e não apaga dados.

Faça um backup antes da apresentação e outro depois dela (as interações da apresentação também ficam no banco).

## 3. Teste do PWA no celular

O procedimento completo está em [mobile-pwa.md](mobile-pwa.md), seção 4: o que significa o teste, o que a emulação já cobriu e o passo a passo para Android (cabo USB e `adb reverse`, sem certificado) e iPhone (HTTPS na rede local com mkcert). Nenhum dos dois caminhos expõe o computador à internet. Túneis públicos (cloudflared, ngrok) **não** devem ser usados sem autorização da equipe.

Resumo:

1. Back-end: `cd api; mvn spring-boot:run`.
2. Front-end: `cd app; npx ng build; cd ..`.
3. Android: `python scripts\servir-pwa.py` e `adb reverse tcp:4300 tcp:4300` (ou "Port forwarding" em `chrome://inspect`); no celular, `http://localhost:4300`.
   iPhone: `mkcert -cert-file certificado.pem -key-file chave.pem <IP> localhost` e `python scripts\servir-pwa.py --rede --https certificado.pem chave.pem`; no Safari, `https://<IP>:4300`, depois de confiar no certificado raiz do mkcert.
4. Siga o roteiro de 7 verificações (navegação por toque, instalação, modo aplicativo, modo avião, reconexão, atualização, tema e fonte grande).
5. Registre tudo na ficha de [testes.md](testes.md), seção 6, e atualize o slide 11 da apresentação.

## 4. PostgreSQL

**Feito em 03/12/2026:** a API foi executada com o perfil `postgres` num PostgreSQL 16 descartável e comparada rota a rota com a API em H2 (224 requisições, nenhuma diferença depois da correção da ordem das fontes). Detalhes, limites e os comandos para repetir no Windows com Docker estão em [testes.md](testes.md), seção 4.5. Use sempre um banco **descartável**, nunca um banco com dados reais; o H2 local (`api/data`) não é tocado nesse teste.

## 5. Repositório: push e acesso

O repositório é `github.com/calemao/museu-do-software`. O `git push` foi autorizado em 03/12/2026, depois de uma auditoria de segurança da árvore e do histórico (sem segredos, bancos, backups ou logs versionados; senha do PostgreSQL só por variável de ambiente). O push não pôde ser feito a partir do ambiente da ferramenta de IA, que só tem permissão de leitura no GitHub; deve ser feito no terminal do computador:

```powershell
cd C:\Dev\Projetos\museu-do-software
git status          # deve estar limpo
git log --oneline origin/main..HEAD
git push origin main
```

Para dar acesso a um professor enquanto o repositório for privado: no GitHub, repositório → **Settings** → **Collaborators** → **Add people** → usuário ou e-mail do professor → papel **Read**. A mudança para público é feita pelo dono do repositório, em **Settings** → **General** → **Danger Zone** → **Change visibility**.

Antes de tornar público: os e-mails de autor dos commits ficam visíveis no histórico. As imagens do acervo são referenciadas por endereço e não estão no repositório; as capturas de tela em `docs/img/telas` e nos slides foram feitas com as fotos externas trocadas por blocos cinza, então não redistribuem imagens de terceiros. O site publicado, porém, exibe essas imagens: confira `docs/licencas-imagens.md` (13 imagens com ponto de atenção, classificadas em [conformidade.md](conformidade.md), seção 10).

## 6. Hospedagem com HTTPS (avaliação, nada publicado)

Para alguém testar sem o computador da equipe ligado, o museu precisa de um endereço HTTPS público. Alternativas:

| Opção | Front-end | API | Banco | Observações |
| --- | --- | --- | --- | --- |
| Serviços gerenciados | Hospedagem de site estático com fallback de SPA (ex.: Cloudflare Pages, Netlify, Vercel) | Serviço de contêiner ou de aplicações Java (ex.: Render, Railway, Fly.io) | PostgreSQL gerenciado (ex.: Neon, Supabase) com o perfil `postgres` | Front e API em domínios diferentes: seria preciso configurar a URL da API no build ou um *rewrite* `/api/*` no serviço do front |
| Servidor próprio (VPS) | Nginx servindo `app/dist/app/browser` com HTTPS (Let's Encrypt) | `java -jar` da API atrás do mesmo Nginx (`/api` → 8080) | PostgreSQL no mesmo servidor | Mesmo endereço para tudo, sem mudar o app; mais manutenção |

Serviços gratuitos costumam ter disco temporário, então o H2 em arquivo perderia as interações a cada reinício; por isso a opção gerenciada pede PostgreSQL (já validado com a API). Planos e limites gratuitos mudam com frequência. **Nada deve ser publicado sem autorização da equipe.**

## 7. Pendências com os professores

| Assunto | Situação |
| --- | --- |
| React Native ou PWA (Construção de Software II) | **Resolvido:** a professora autorizou o Angular + PWA |
| Declaração de uso de IA | **Resolvido:** não foi pedida; a menção será oral (roteiro) |
| "Respostas e progresso nos desafios" (mensagem 7.1 abaixo) | Sem resposta registrada |
| Subdivisão do eixo Software e requisito 3.1.2 (mensagem 7.2 abaixo) | Sem resposta registrada |
| Nome do(a) professor(a) de Teste de Software e de Análise e Projeto de Algoritmos | Preencher "[preencher]" nos documentos de `entregas/` |

Se alguma dessas respostas já tiver chegado, registre aqui e em [conformidade.md](conformidade.md).

### 7.1 "Respostas e progresso nos desafios"

> Professor(a), o documento do PI pede que a API grave as interações do visitante, incluindo "respostas e progresso nos desafios". Como o nosso projeto é da Abordagem 1 (Museu Web Responsivo), sem jogos nem desafios, a API registra os períodos, eixos, verbetes, personagens, tecnologias, percursos e buscas acessados, com data e hora, tipo de evento, tela e sessão, e mostra as estatísticas numa página de uso. Esse registro de navegação atende ao requisito no caso do museu web, ou o(a) senhor(a) espera algum tipo de desafio ou progresso também nessa abordagem?

### 7.2 Subdivisão do eixo Software

> Professor(a), o documento do PI define quatro eixos temáticos (Segurança da Computação, Hardware, Software e Inteligência Artificial), e o nosso projeto trata do eixo Software. Para organizar o acervo, dividimos esse eixo em quatro categorias próprias: Fundamentos e linguagens, Sistemas e plataformas, Sociedade e mercado, e Contexto de hardware. Essa subdivisão é uma proposta da equipe e não aparece no documento. Podemos mantê-la, ou o(a) senhor(a) prefere outra organização? Além disso, o requisito 3.1.2 pede que o sistema apresente informações relacionadas aos quatro eixos. Como cada grupo fica com um eixo, entendemos que basta tratar o eixo Software, citando os outros eixos só quando o verbete depende deles (por exemplo, o contexto de hardware). Esse entendimento está correto?

## 8. Riscos para a entrega

| Risco | Impacto | O que fazer |
| --- | --- | --- |
| Commits não enviados ao GitHub | Alto se esquecer | `git push origin main` no terminal do computador (seção 5) |
| Sem backup válido do banco | Médio | Rodar `backup-banco.ps1` com a API parada |
| PWA não testado em celular real | Médio: a apresentação não pode afirmar que funciona no celular | Fazer o teste da seção 3 e registrar; se não der tempo, dizer que foi verificado só por emulação |
| Nome do professor em branco nos documentos | Baixo | Preencher "[preencher]" nos arquivos `.md` de cada pasta de `entregas/` (Construção de Software II, Teste de Software, IHC, Análise de Algoritmos, Paradigmas e Empreendedorismo) e regenerar (`python scripts/gerar_documentos.py`) |
| Fotos externas não carregarem na apresentação | Baixo a médio | Visitar antes as páginas da demonstração; plano B com os slides |
| Protótipo de IHC não registrado | Médio na avaliação de IHC | Nenhum esboço foi encontrado; assumir a lacuna (documentada em `ihc.md`) |
| Personas e BMC sem pesquisa própria | Médio na avaliação de Empreendedorismo | Fazer ao menos 3 entrevistas com o roteiro pronto, se houver tempo |
| Sem teste com usuários nem com leitor de tela | Médio na avaliação de IHC | Roteiros prontos em `docs/pesquisa/`; não declarar resultado sem aplicação |
| Respostas sobre eixos e "progresso nos desafios" não chegarem | Médio | Manter a ressalva na apresentação e na matriz de conformidade |

## 9. Checklist por prazo

| Prazo | Ação | Prioridade | Responsável |
| --- | --- | --- | --- |
| Até 04/12 | `git push origin main` no terminal do computador (seção 5) | Alta | Christian Amsberg Janner (dono do repositório) |
| Até 04/12 | Backup do banco com a API parada (seção 2) | Alta | Quem estiver com o computador da apresentação |
| Até 04/12 | Teste do PWA em ao menos um celular (seção 3) e registro na ficha | Alta | Equipe (precisa de um celular e do computador) |
| Até 05/12 | Preencher o nome dos professores e regenerar os PDFs | Alta | Equipe |
| Até 05/12 | Entregar os PDFs de Teste de Software e de Análise e Projeto de Algoritmos e o link do repositório | Alta | Equipe |
| Até 05/12 | Se possível: teste de usabilidade com 3 a 5 pessoas, entrevistas e leitor de tela (`docs/pesquisa/`) | Média | Equipe (depende de participantes) |
| Até 07/12 | Confirmar a divisão das falas (proposta no roteiro) e ensaiar com cronômetro | Alta | Os três integrantes |
| Até 07/12 | Atualizar o slide 11 com o resultado do celular, se o teste for feito | Média | Equipe |
| 07/12 | Backup do banco antes e depois da apresentação | Média | Quem estiver com o computador |
| Depois | Mudar o repositório para público, se e quando decidido | — | Christian Amsberg Janner |
