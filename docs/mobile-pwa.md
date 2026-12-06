# Versão mobile: aplicativo web progressivo (PWA)

## 1. Decisão

O Museu do Software chega ao celular como **PWA**: o mesmo app Angular, com layout próprio para telas pequenas, instalável na Tela de Início e capaz de reabrir sem internet as páginas já visitadas. Não há um segundo código-fonte para celular.

Decisão tomada em 28/11/2026 e registrada em [decisoes.md](decisoes.md).

### Alternativas avaliadas

| Opção | Vantagens | Desvantagens | Situação |
| --- | --- | --- | --- |
| **Só site responsivo** | Nenhum trabalho extra | Não instala, não funciona sem internet, depende de lembrar o endereço | Já existia; serviu de base |
| **PWA em Angular** (escolhida) | Mesmo código, mesma API e mesmos dados; instala no Android e no iPhone sem loja; cache para uso sem internet; atualizações chegam sozinhas | No iPhone a instalação é manual e algumas APIs são limitadas; exige HTTPS | Implementada |
| React Native com Expo | App nativo de verdade; atende ao texto do PDF de Construção de Software II | Segundo código-fonte inteiro em outra stack; reescrever 15 telas e os interativos a uma semana da entrega | Não adotada; o Angular + PWA foi autorizado pelos professores responsáveis |
| Capacitor ou Ionic (empacotar o Angular) | Gera apps de loja a partir do mesmo código | Precisa de Android Studio e Xcode, contas de loja e assinatura; pouco ganho sobre o PWA para um museu de leitura | Não adotada |
| Flutter, Kotlin ou Swift | Desempenho nativo | Outra linguagem e outro código; fora do escopo | Descartada |

### Relação com o PDF

O PDF de Construção de Software II pede um aplicativo em **React Native com TypeScript** e avalia o uso de hooks. O projeto foi implementado em Angular, a stack que a equipe domina, e o requisito de celular é atendido pelo PWA. As equivalências com os hooks estão em [paradigmas-programacao.md](paradigmas-programacao.md), critério 5.

**A arquitetura Angular + PWA, no lugar de React Native, foi autorizada pela professora líder do Projeto Integrador, Carmen Cecilia Centeno da Silva, e pelo professor de Construção de Software II, Jonatas Edward Dias De Oliveira.** Por isso não há app Expo.

A escolha também se apoia em dados de uso: 65% dos usuários de internet no Brasil acessaram a rede só pelo celular em 2025 (TIC Domicílios 2025; ver [personas.md](personas.md)).

## 2. O que foi implementado

| Recurso | Implementação |
| --- | --- |
| Manifesto | `app/public/manifest.webmanifest`: nome, nome curto "Museu Software", `display: standalone`, cores, idioma pt-BR, 10 ícones (8 comuns e 2 máscaráveis), atalhos para Linha do tempo, Software no Brasil e Percursos |
| Service worker | `@angular/service-worker`, configurado em `app/ngsw-config.json` e registrado em `app.config.ts` só no build de produção, 30 s depois de o app ficar estável |
| Ícones e tela de abertura | Gerados a partir do símbolo da marca; a tela de abertura do Android é montada pelo sistema com o ícone, o nome e a cor de fundo `#0a0e13` |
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

## 4. Teste em celular físico

### 4.1. O que é e por que importa

Testar a PWA num celular de verdade é conferir se o museu se comporta como **aplicativo**, e não só como site que se ajusta à tela: se aparece a opção de instalar, se o ícone vai para a tela inicial, se abre em tela cheia (sem a barra de endereço), se reabre sem internet o que já foi visitado e se avisa quando há versão nova. A emulação no Chromium confirma a configuração (manifesto, service worker, cache, layout), mas não reproduz o sistema do aparelho: o convite de instalação do Android, o menu Compartilhar do Safari, o teclado virtual, a barra de gestos, o entalhe da tela, o modo avião e a forma como cada sistema guarda o cache. Como o requisito de celular de Construção de Software II é atendido pela PWA, essa é a evidência que mostra que a escolha funciona na prática.

### 4.2. O que a emulação já validou e o que só o aparelho valida

| Item | Emulação (Chromium) | Exige aparelho físico |
| --- | --- | --- |
| Manifesto, ícones, critérios de instalação | Validado (`testar-pwa.mjs`) | Ícone e nome na tela inicial de verdade |
| Service worker e cache da interface e da API | Validado | Comportamento com o modo avião do sistema |
| Atualização de versão | Validado (`testar-pwa.mjs --atualizacao`) | Aviso aparecendo no app instalado |
| Layout de 320 a 1440 px, alvos de toque, barra inferior | Validado (`testar-responsividade.mjs`) | Toque real, teclado virtual, entalhe, barra de gestos, fonte grande do sistema |
| Convite "Instalar o aplicativo" (Android) | Simulado | Diálogo real do Chrome |
| Instalação pelo Safari (iPhone) | Não é possível | Compartilhar → Adicionar à Tela de Início |
| Abrir em modo aplicativo (`standalone`) | Parcial | Abertura pelo ícone, sem a barra do navegador |

### 4.3. Por que não basta o endereço da rede local

O service worker, sem o qual não há instalação nem uso sem internet, só funciona em **contexto seguro**: HTTPS ou `localhost`. Pelo endereço `http://192.168.x.x` o celular mostra o layout, mas não instala. Por isso há dois caminhos, nenhum deles exposto à internet:

- **Android:** cabo USB e encaminhamento de porta. O celular acessa `http://localhost:4300`, que conta como contexto seguro. Não precisa de certificado nem de rede.
- **iPhone:** HTTPS na rede local com um certificado criado no próprio computador (mkcert). O museu fica visível só para aparelhos da mesma rede Wi-Fi, enquanto o servidor estiver aberto.

Túneis públicos (cloudflared, ngrok e semelhantes) deixam o museu acessível pela internet. **Não use sem autorização da equipe.**

### 4.4. Passo a passo (Windows, PowerShell)

**1. Back-end** (terminal 1, na raiz do repositório):

```powershell
cd api
mvn spring-boot:run
# espere "Started MuseuApiApplication"; teste em http://localhost:8080/api/periodos
```

**2. Build de produção do front-end** (terminal 2):

```powershell
cd app
npm ci          # só na primeira vez
npx ng build    # gera app\dist\app\browser, com o service worker
cd ..
```

**3a. Android, pelo cabo USB (recomendado):**

1. No celular: Configurações → Sobre o telefone → toque 7 vezes em "Número da versão" para liberar as opções de desenvolvedor; depois, em Opções do desenvolvedor, ligue "Depuração USB".
2. No computador (terminal 2):

   ```powershell
   node scripts\servir-pwa.mjs                # atende só este computador (127.0.0.1)
   ```

3. Em outro terminal, encaminhe a porta. Use um dos dois jeitos:
   - com o Android SDK instalado: `adb devices` (aceite o pedido no celular) e `adb reverse tcp:4300 tcp:4300`;
   - sem linha de comando: no Chrome do computador, abra `chrome://inspect/#devices`, clique em "Port forwarding", adicione `4300` → `localhost:4300` e marque "Enable port forwarding".
4. No Chrome do celular, abra `http://localhost:4300`.

**3b. iPhone, por HTTPS na rede local:**

1. Instale o mkcert (por exemplo, `winget install FiloSottile.mkcert`) e crie a autoridade local: `mkcert -install`.
2. Descubra o IP do computador (`ipconfig`, linha "Endereço IPv4", por exemplo `192.168.1.120`) e gere o certificado:

   ```powershell
   mkcert -cert-file certificado.pem -key-file chave.pem 192.168.1.120 localhost
   node scripts\servir-pwa.mjs --rede --https certificado.pem chave.pem
   ```

   O Windows pode pedir permissão de firewall: libere só para **redes privadas**. Os arquivos `.pem` não vão para o Git; apague-os depois do teste.
3. Leve o certificado raiz ao iPhone: o comando `mkcert -CAROOT` mostra a pasta; envie o arquivo `rootCA.pem` ao celular (por e-mail para si mesmo ou AirDrop) e abra-o. Depois, em Ajustes → Geral → VPN e Gerenciamento de Dispositivos, instale o perfil; e em Ajustes → Geral → Sobre → Ajustes de Confiança de Certificados, ative a confiança total.
4. No Safari do iPhone, abra `https://192.168.1.120:4300`.
5. Ao terminar, pare o servidor (Ctrl+C) e remova o perfil do iPhone.

O mesmo caminho do 3b serve para um Android sem cabo; nesse caso, instale o `rootCA.pem` em Configurações → Segurança → Criptografia e credenciais → Instalar certificado → Certificado de CA.

### 4.5. Roteiro de verificação no aparelho

Faça na ordem e registre na ficha de [testes.md](testes.md), seção 6.

| # | Verificação | Android (Chrome) | iPhone (Safari) |
| --- | --- | --- | --- |
| 1 | Abrir o museu e navegar por toque: barra inferior, menu Mais, um verbete, o sumário "Nesta página", voltar | Igual | Igual |
| 2 | Instalar | Menu Mais → "Instalar o aplicativo" (diálogo do Chrome) ou menu ⋮ → "Instalar app" | Compartilhar → "Adicionar à Tela de Início" (não há convite automático) |
| 3 | Abrir pelo ícone e conferir o modo aplicativo | Sem barra de endereço, com tela de abertura do sistema | Sem barra do Safari |
| 4 | Visitar 3 verbetes com internet; ligar o modo avião; reabrir o app e os 3 verbetes | Abrem; num verbete não visitado aparece o aviso de sem conexão | Igual |
| 5 | Desligar o modo avião | Aparece "Conexão restabelecida" | Igual |
| 6 | Atualização: com o app instalado, rode no computador `node scripts\testar-pwa.mjs http://localhost:4300 --atualizacao` (gera uma versão de teste em `app/dist`) e reabra o app | Aparece "Há uma versão nova do museu"; Atualizar recarrega | Igual (pode exigir fechar e abrir o app) |
| 7 | Tema escuro e claro, fonte grande do sistema e giro da tela | Nada cortado nem sobreposto | Igual |

Depois do item 6, rode `cd app; npx ng build` para voltar à versão normal.

### 4.6. Diferenças entre Android e iPhone

- **Instalação:** o Android oferece o diálogo do próprio Chrome, que o museu só abre quando o visitante toca em "Instalar o aplicativo"; no iPhone, a instalação é sempre manual, pelo Safari.
- **Navegador:** no Android, Chrome, Edge e Samsung Internet instalam PWAs; no iPhone, use o Safari (em versões antigas do iOS, só ele instala).
- **Cache:** o iOS pode apagar os dados de um site pouco usado depois de algumas semanas; o app volta a baixar o que precisar na próxima visita com internet.
- **Atualização:** no iPhone, o aviso de versão nova costuma aparecer só depois de fechar o app por completo e abrir de novo.

Para produção, o papel do `servir-pwa.mjs` seria de um servidor com certificado público (por exemplo, Nginx com Let's Encrypt), servindo `app/dist/app/browser` e encaminhando `/api` para a API.

## 5. Limitações do iOS

- Não existe convite automático de instalação; a instalação é feita pelo menu Compartilhar do Safari.
- Em versões antigas do iOS, só o Safari instala PWAs.
- O sistema pode apagar o cache de um site pouco usado depois de algumas semanas; o app volta a baixar o que precisar na próxima visita com internet.
- Recursos como notificações não são usados pelo museu, então as diferenças de suporte nessa área não afetam o projeto.

## 6. Verificação

| Script | O que confere | Resultado em 28/11/2026 |
| --- | --- | --- |
| `scripts/testar-pwa.mjs` | Critérios de instalação, manifesto, ícones, service worker, comportamento sem internet, avisos e (com `--atualizacao`) a troca de versão | Todos OK (Chromium); repetido em 03/12/2026 |
| `scripts/testar-responsividade.mjs` | 7 larguras de 320 a 1440 px em 86 páginas: rolagem horizontal, alvos de toque e barra inferior | 0 falhas (Chromium com toque emulado); repetido em 03/12/2026, depois de ajustar a espera pelas imagens |
| Auditoria das páginas (script retirado em 05/12/2026) | Os 71 verbetes no celular e no computador, nos dois temas | 0 falhas |

Todos os resultados acima vêm de **emulação no Chromium**. O teste em aparelho físico ainda não foi feito; o procedimento está na seção 4 deste documento e a ficha, em [testes.md](testes.md), seção 6.

```powershell
npm install --prefix scripts
npx --prefix scripts playwright install chromium
node scripts\testar-pwa.mjs http://localhost:4300
node scripts\testar-pwa.mjs http://localhost:4300 --atualizacao
node scripts\testar-responsividade.mjs http://localhost:4300
```
