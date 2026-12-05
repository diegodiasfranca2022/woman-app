# WOMAN — Etapa 19: fundação de banco de dados

## Entregue nesta etapa
- Prisma Client como camada de acesso ao PostgreSQL.
- Serviço NestJS com ciclo de vida de conexão.
- Conexão iniciada somente quando `DATABASE_URL` estiver configurada.
- Validação do schema Prisma no pipeline de integração contínua.
- Geração do Prisma Client antes da compilação da API.

## Como configurar localmente
1. Instale Node.js 20 ou superior.
2. Configure um PostgreSQL de desenvolvimento, preferencialmente isolado e sem dados pessoais reais.
3. Copie `.env.example` para `.env` e configure `DATABASE_URL` com as credenciais locais.
4. Execute `npm install`, `npm run prisma:validate` e `npm run prisma:generate`.
5. Revise o schema e gere uma migração com `npm run prisma:migrate:dev -- --name initial`.

Não inclua o arquivo `.env`, senhas ou URLs com credenciais no Git. Não execute migrações em produção a partir de um dispositivo pessoal ou sem revisão, backup e plano de reversão.

## Limites
A rota `GET /v1/health` continua sendo apenas uma verificação de vida do processo; não comprova disponibilidade do banco. Nenhum endpoint de cadastro ou ocorrência foi criado nesta etapa. Não enviar dados reais nem conectar o aplicativo público.

## Antes de produção
- banco gerenciado com TLS, backups testados, restauração e controle de acesso mínimo;
- migrações revisadas e aplicadas por pipeline controlado;
- autenticação forte, autorização por recurso e isolamento multiusuário;
- trilha de auditoria, retenção e descarte definidos;
- avaliação LGPD, resposta a incidentes e revisão independente de segurança.
