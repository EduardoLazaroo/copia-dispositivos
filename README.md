# Projeto Mobile Master

Aplicativo de referência construído ao vivo nas aulas de **Desenvolvimento de Aplicativos Móveis**, com Ionic + Angular + Capacitor e uma API Node.js/Express de apoio.

![Ionic](https://img.shields.io/badge/Ionic-8-3880FF?logo=ionic&logoColor=white)
![Angular](https://img.shields.io/badge/Angular-20-DD0031?logo=angular&logoColor=white)
![Capacitor](https://img.shields.io/badge/Capacitor-8-119EFF?logo=capacitor&logoColor=white)
![Node.js](https://img.shields.io/badge/Node.js-Express-339933?logo=node.js&logoColor=white)
![Licença](https://img.shields.io/badge/licen%C3%A7a-MIT-green)

> Contexto: material didático da disciplina Desenvolvimento de Aplicativos Móveis da UNIVEM (Universidade de Marília), ministrada por Eduardo Lázaro no 2º semestre de 2026. O código evoluiu aula a aula (aulas 01 a 16) e os comentários no código são intencionalmente explicativos, pensados para os alunos.

## Sobre

O repositório reúne as duas partes usadas em sala:

- **`projeto_mobile/`**: o aplicativo Ionic/Angular (componentes standalone) que os alunos constroem ao longo do semestre. Ele mostra interfaces com componentes Ionic, navegação com rotas, abas e menu lateral, consumo de API REST, persistência local com Capacitor Preferences, autenticação com JWT (guard e interceptor HTTP) e acesso a recursos nativos (câmera, galeria, GPS e status de rede).
- **`agenda-mobile-api/`**: uma API Express mínima que serve de backend para as aulas de REST e autenticação. Os produtos ficam em um array em memória e o login usa uma credencial fixa de demonstração, o que deixa o foco da aula no lado mobile.

O plano de ensino e a matriz que relaciona cada aula a uma entrega no projeto estão em [`projeto_mobile/docs/`](projeto_mobile/docs/).

## Funcionalidades

- Login com JWT: o token e o usuário ficam salvos no dispositivo e um interceptor envia `Authorization: Bearer` nas requisições.
- Rotas protegidas por `authGuard` (abas, produtos, configurações, sensores, detalhes).
- Cadastro de usuário com validação de formulário (envio simulado).
- Painel inicial e perfil com estado compartilhado via `BehaviorSubject` (alterar o nome no perfil atualiza o painel).
- Lista de produtos consumida da API, com exclusão confirmada por alerta e cache local para uso offline.
- Preferências do usuário (modo escuro e e-mail lembrado) salvas com Capacitor Preferences.
- Captura de foto pela câmera ou galeria (Capacitor Camera + PWA Elements no navegador).
- Status de rede em tempo real e coordenadas de GPS (Capacitor Network e Geolocation).
- Rota com parâmetro (`/detalhes/:id`).

## Demonstração

Capturas do app rodando no navegador em tamanho de celular (390 x 844), com a API local ativa.

| Login | Cadastro | Painel inicial |
|---|---|---|
| ![Login](docs/screenshots/01-login.png) | ![Cadastro](docs/screenshots/02-cadastro.png) | ![Painel inicial](docs/screenshots/03-inicio.png) |

| Perfil | Produtos (via API) | Configurações |
|---|---|---|
| ![Perfil](docs/screenshots/04-perfil.png) | ![Produtos](docs/screenshots/05-produtos.png) | ![Configurações](docs/screenshots/06-configuracoes.png) |

| Sensores | Fotos | Menu lateral |
|---|---|---|
| ![Sensores](docs/screenshots/07-sensores.png) | ![Fotos](docs/screenshots/08-fotos.png) | ![Menu lateral](docs/screenshots/09-menu-lateral.png) |

## Tecnologias

| Camada | Tecnologia |
|---|---|
| App mobile | Ionic 8, Angular 20 (standalone), TypeScript 5.9, RxJS |
| Recursos nativos | Capacitor 8 (Preferences, Camera, Geolocation, Network) |
| API | Node.js, Express 4, jsonwebtoken, cors, dotenv |
| Testes | Jasmine + Karma |

## Estrutura do projeto

```
copia-dispositivos/
├── agenda-mobile-api/          # API Express de apoio às aulas
│   ├── src/app.js              # rotas: /health, /produtos, /login, /perfil-protegido
│   ├── src/server.js           # inicialização do servidor
│   └── .env.example
├── projeto_mobile/             # app Ionic + Angular + Capacitor
│   ├── src/app/pages/          # login, cadastro, tabs, inicio, perfil, produtos,
│   │                           # configuracoes, fotos, sensores, detalhes
│   ├── src/app/services/       # auth, produto, storage, usuario, foto, dispositivo
│   ├── src/app/guards/         # authGuard
│   ├── src/app/interceptors/   # jwtInterceptor
│   └── docs/                   # plano de ensino e matriz das aulas
└── docs/screenshots/
```

## Como executar

### Pré-requisitos

- Node.js 20 ou superior e npm
- (Opcional) Android Studio ou Xcode para rodar no emulador/dispositivo com Capacitor

### API

```bash
cd agenda-mobile-api
npm install
cp .env.example .env   # defina JWT_SECRET
npm start              # http://localhost:3000
```

Variáveis de ambiente (veja [`.env.example`](agenda-mobile-api/.env.example)):

| Variável | Descrição |
|---|---|
| `PORT` | Porta da API (padrão 3000) |
| `JWT_SECRET` | Chave usada para assinar os tokens JWT (obrigatória) |

Endpoints:

| Método | Rota | Descrição |
|---|---|---|
| GET | `/health` | Verificação de status |
| GET | `/produtos` | Lista os produtos em memória |
| POST | `/produtos` | Cria um produto (`nome`, `preco`, `categoria`) |
| DELETE | `/produtos/:id` | Remove um produto |
| POST | `/login` | Autentica e devolve um token JWT |
| GET | `/perfil-protegido` | Exemplo de rota que exige token |

**Credencial de demonstração:** `aluno@faculdade.edu.br` / `123456`. Ela é fixa no código apenas para fins didáticos e já vem preenchida na tela de login.

### App

```bash
cd projeto_mobile
npm install
npm start              # http://localhost:4200 (ng serve)
```

Com a API rodando, faça login com a credencial de demonstração. Telas sem link no menu podem ser abertas pela URL: `/produtos`, `/configuracoes`, `/fotos`, `/sensores` e `/detalhes/1`.

### Testes e build

```bash
cd projeto_mobile
npm test               # Jasmine + Karma
npm run build          # gera a pasta www/
npx cap sync android   # opcional: copia o build para o projeto nativo
```

## Autor

**Eduardo Lázaro** — [GitHub](https://github.com/EduardoLazaroo) · [LinkedIn](https://www.linkedin.com/in/eduardo-lazaro666/)

## Licença

Distribuído sob a licença MIT. Veja [LICENSE](LICENSE).
