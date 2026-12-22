# Portfólio de Vinícius Machado de Carvalho

Site responsivo com HTML, CSS e JavaScript, hospedagem na Vercel e catálogo de projetos consultado por uma Vercel Function no Lakebase Postgres (Neon).

- `public/`: páginas, fotografia e currículo.
- `api/projects.js`: endpoint GET de leitura dos projetos publicados.
- `database/001_portfolio_projects.sql`: estrutura e dados iniciais do catálogo.
- Configure `DATABASE_URL` como variável de ambiente secreta na Vercel. Não coloque credenciais no Git.
- A página mantém os dados iniciais dos projetos quando a API fica indisponível.

Para desenvolvimento, instale as dependências com `npm install`, configure uma conexão de desenvolvimento em `.env.local` e execute `vercel dev` com a Vercel CLI.
