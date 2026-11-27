# Museu do Software — Web (Angular)

Front-end responsivo do Museu do Software (Projeto Integrador 2026/2). Consome a API Spring Boot da pasta `../api`.

## Requisitos
- Node.js 20+ e npm
- API rodando em `http://localhost:8080` (veja `../README.md`)

## Rodar
```powershell
cd app
npm install
npm start
```
Abra http://localhost:4200. As chamadas a `/api` são encaminhadas à API por `proxy.conf.json`.

## Build de produção
```powershell
npm run build
```
Saída em `dist/app`.

## Estrutura
- `src/app/core` — modelos, serviço da API, registro de interações, utilitários
- `src/app/shared` — componentes reutilizáveis (card de evento, lista de fontes, carregamento)
- `src/app/pages` — telas (início, linha do tempo, período, evento, personagens, tecnologias, exposições, busca, referências, estatísticas)

## Acessibilidade e responsividade
Skip link, foco movido ao conteúdo após navegar, alvos de toque de 44px, `prefers-color-scheme`, `prefers-reduced-motion` e layout em grade adaptável.
