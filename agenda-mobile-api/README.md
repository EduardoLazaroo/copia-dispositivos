# agenda-mobile-api

API Node.js + Express usada como backend nas aulas práticas de Desenvolvimento de Aplicativos Móveis.

```bash
npm install
cp .env.example .env   # defina JWT_SECRET
npm start              # http://localhost:3000
```

| Método | Rota | Descrição |
|---|---|---|
| GET | `/health` | Verificação de status (`{ "status": "ok" }`) |
| GET | `/produtos` | Lista os produtos (array em memória) |
| POST | `/produtos` | Cria um produto (`nome`, `preco`, `categoria`) |
| DELETE | `/produtos/:id` | Remove um produto |
| POST | `/login` | Autentica e devolve um token JWT válido por 2 horas |
| GET | `/perfil-protegido` | Rota de exemplo que exige `Authorization: Bearer <token>` |

O login usa uma credencial fixa de demonstração (`aluno@faculdade.edu.br` / `123456`), apenas para fins didáticos. Os dados ficam em memória e são reiniciados a cada execução.

Mais detalhes no [README da raiz](../README.md).
