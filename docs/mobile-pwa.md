# Versão mobile: aplicativo web progressivo (PWA)

## 1. Decisão

O Museu do Software chega ao celular como **PWA**: o mesmo app Angular, com layout próprio para telas pequenas, instalável na Tela de Início e capaz de reabrir sem internet as páginas já visitadas. Não há um segundo código-fonte para celular.

Decisão tomada em 28/11/2026 e registrada em [decisoes.md](decisoes.md).

### Alternativas avaliadas

| Opção | Vantagens | Desvantagens | Situação |
| --- | --- | --- | --- |
| **Só site responsivo** | Nenhum trabalho extra | Não instala, não funciona sem internet, depende de lembrar o endereço | Já existia; serviu de base |
| **PWA em Angular** (escolhida) | Mesmo código, mesma API e mesmos dados; instala no Android e no iPhone sem loja; cache para uso sem internet; atualizações chegam sozinhas | No iPhone a instalação é manual e algumas APIs são limitadas; exige HTTPS | Implementada |
| React Native com Expo | App nativo de verdade; atende ao texto do PDF de Construção de Software II | Segundo código-fonte inteiro em outra stack; reescrever 15 telas e os interativos a uma semana da entrega | Não adotada agora; pode consumir a mesma API depois |
| Capacitor ou Ionic (empacotar o Angular) | Gera apps de loja a partir do mesmo código | Precisa de Android Studio e Xcode, contas de loja e assinatura; pouco ganho sobre o PWA para um museu de leitura | Não adotada |
| Flutter, Kotlin ou Swift | Desempenho nativo | Outra linguagem e outro código; fora do escopo | Descartada |

### Relação com o PDF

O PDF de Construção de Software II pede um aplicativo em **React Native com TypeScript** e avalia o uso de hooks. O projeto foi implementado em Angular, a stack que a equipe domina, e o requisito de celular é atendido pelo PWA. As equivalências com os hooks estão em [paradigmas.md](paradigmas.md), seção 3. **Esta escolha deve ser confirmada com o professor da disciplina.** Se ele exigir React Native, um app Expo pode ser feito consumindo a mesma API sem mudar o back-end.

A escolha também se apoia em dados de uso: 60% dos usuários de internet no Brasil acessam a rede só pelo celular (TIC Domicílios 2024; ver [personas.md](personas.md)).

## 2. O que foi implementado

| Recurso | Implementação |
| --- | --- |
| Manifesto | `app/public/manifest.webmanifest`: nome, nome curto "Museu Software", `display: standalone`, cores, idioma pt-BR, 10 ícones (8 comuns e 2 máscaráveis), atalhos para Linha do tempo, Software no Brasil e Percursos |
| Service worker | `@angular/service-worker`, configurado em `app/ngsw-config.json` e registrado em `app.config.ts` só no build de produção, 30 s depois de o app ficar estável |
| Ícones e tela de abertura | `scripts/gerar_icones_pwa.py`; a tela de abertura do Android é montada pelo sistema com o ícone, o nome e a cor de fundo `#0a0e13` |
| Instalação no Android e no desktop | `PwaService` guarda o evento `beforeinstallprompt` e só abre o diálogo quando o visitante toca em "Instalar o aplicativo" (menu Mais, rodapé ou página Sobre). Não há pop-up automático |
| Instalação no iPhone | O Safari não tem convite automático. O menu mostra "Instalar no iPhone", que leva ao passo a passo em Sobre (Compartilhar → Adicionar à Tela de Início). Meta tags `apple-mobile-web-app-*` e `apple-touch-icon` |
| Atualizações | `SwUpdate` procura versão nova a cada 6 horas e quando o app volta a ficar visível. Com uma versão pronta, aparece "Há uma versão nova do museu" com o botão Atualizar. Se o cache ficar inconsistente, o app recarrega sozinho |
| Sem conexão | Avisos discretos de "Sem conexão" e "Conexão restabelecida"; mensagem própria quando a página pedida nunca foi aberta no aparelho |
| Layout de celular | Barra inferior fixa, cabeçalho de uma linha, menu em folha inferior com véu, sumário recolhível no verbete, alvos de 44 px no toque, respeito ao entalhe e à barra de gestos |
| Barra do navegador | `theme-color` acompanha o tema (claro ou escuro) |

## 3. O que funciona sem internet (e o que não funciona)

O app **não** promete funcionamento offline completo.

| Funciona sem internet | Não funciona sem internet |
| --- | --- |
| Abrir o app instalado (a interface fica no cache) | Páginas que nunca foram abertas neste aparelho |
| Qualquer página já visitada, com o texto como estava na última visita | Busca de termos novos (cada busca consulta a API) |
| Fontes tipográficas e ícones | Fotos dos verbetes: vêm de outros sites (Wikimedia Commons e outros), e o service worker do Angular não guarda imagens de outros domínios. Só aparecem se o próprio navegador as tiver no cache dele |
| Tema claro e escuro | Registro de interações (fica sem enviar; o envio nunca bloqueia a navegação) |
| | Estatísticas de uso |

Estratégia de cache:

- **Interface** (`index.html`, JavaScript, CSS, manifesto): baixada na instalação (`prefetch`) e atualizada a cada versão.
- **Fontes e ícones**: guardados quando usados pela primeira vez (`lazy`).
- **Respostas da API** (`/api/**`): estratégia `freshness`, que tenta sempre a rede primeiro (até 6 s) e só usa a cópia guardada se a rede falhar. Até 400 respostas, válidas por 7 dias. O visitante nunca vê conteúdo velho quando está conectado.
- **Navegação**: qualquer rota do app abre a interface, exceto `/api`, `/v3` e o Swagger.

## 4. HTTPS e testes no celular

Service workers só funcionam em **HTTPS** ou em `localhost`. Por isso:

- No computador, `http://localhost` já permite testar tudo.
- No celular, o endereço de rede local (`http://192.168.x.x`) **não** ativa o service worker nem a instalação. É preciso um túnel HTTPS.

Passo a passo (Windows, PowerShell):

```powershell
# 1. API
cd api; mvn spring-boot:run

# 2. em outro terminal: build de produção do app e servidor com proxy para a API
cd app; npx ng build; cd ..
python scripts\servir-pwa.py --porta 4300 --api http://localhost:8080

# 3. em outro terminal: túnel HTTPS (um dos dois)
cloudflared tunnel --url http://localhost:4300
# ou: ngrok http 4300
```

O túnel mostra um endereço `https://...`. Abra esse endereço no celular.

**Atenção:** enquanto o túnel estiver aberto, o museu fica acessível pela internet a quem tiver o endereço. Abra só durante o teste e feche com Ctrl+C ao terminar. O passo a passo completo, com a ficha de registro, está em [entrega.md](entrega.md), seção 3.

`scripts/servir-pwa.py` entrega os arquivos do build com o fallback da SPA, encaminha `/api`, `/v3` e o Swagger para a API e desliga o cache HTTP de `index.html`, `ngsw-worker.js`, `ngsw.json` e do manifesto, para que versões novas sejam percebidas.

Para produção, o mesmo papel seria de um servidor com certificado (por exemplo, Nginx com Let's Encrypt), servindo `app/dist/app/browser` e encaminhando `/api` para a API.

## 5. Limitações do iOS

- Não existe convite automático de instalação; a instalação é feita pelo menu Compartilhar do Safari.
- Em versões antigas do iOS, só o Safari instala PWAs.
- O sistema pode apagar o cache de um site pouco usado depois de algumas semanas; o app volta a baixar o que precisar na próxima visita com internet.
- Recursos como notificações não são usados pelo museu, então as diferenças de suporte nessa área não afetam o projeto.

## 6. Verificação

| Script | O que confere | Resultado em 28/11/2026 |
| --- | --- | --- |
| `scripts/testar-pwa.py` | Critérios de instalação, manifesto, ícones, service worker, comportamento sem internet, avisos e (com `--atualizacao`) a troca de versão | Todos OK (Chromium) |
| `scripts/testar-responsividade.py` | 7 larguras de 320 a 1440 px em 86 páginas: rolagem horizontal, alvos de toque e barra inferior | 0 falhas (Chromium com toque emulado) |
| `scripts/auditoria-paginas.py` | Os 71 verbetes no celular e no computador, nos dois temas | 0 falhas |

Todos os resultados acima vêm de **emulação no Chromium**. O teste em aparelho físico ainda não foi feito; o roteiro está em [testes.md](testes.md), seção 6.

```powershell
pip install playwright
python -m playwright install chromium
python scripts\testar-pwa.py http://localhost:4300
python scripts\testar-pwa.py http://localhost:4300 --atualizacao
python scripts\testar-responsividade.py http://localhost:4300
```
