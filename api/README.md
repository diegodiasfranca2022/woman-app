# WOMAN API — base inicial

Backend separado em NestJS/Node.js. Este diretório contém uma fundação técnica, ainda sem operações de produção.

## Estado

Implementado:
- bootstrap NestJS;
- cabeçalhos HTTP de segurança com Helmet;
- CORS por allowlist de ambiente;
- validação global de DTOs;
- limitação básica de requisições;
- endpoint público `GET /v1/health` (liveness do processo);
- schema inicial Prisma para PostgreSQL;
- Prisma Client e serviço de conexão, ativado quando `DATABASE_URL` está configurada;
- validação do schema e geração do cliente no CI.

Ainda NÃO implementado:
- autenticação, sessões, recuperação de conta ou MFA;
- migrações aplicadas e banco provisionado;
- criação ou consulta de usuárias/ocorrências;
- autorização por função e isolamento multiusuário;
- notificações, localização ou encaminhamento de emergência;
- integrações com órgãos públicos, prestadores ou pagamentos;
- observabilidade, suporte e operação de plantão.

Não conecte o app de produção a esta API e não envie dados reais.

## Requisitos e comandos locais

- Node.js 20 ou superior
- npm
- PostgreSQL local/de desenvolvimento para testar persistência

```bash
cp .env.example .env
# Configure DATABASE_URL apenas para um banco de desenvolvimento isolado.
npm install
npm run prisma:validate
npm run prisma:generate
npm run build
npm run start:dev
```

A rota de saúde é `GET http://localhost:3000/v1/health`. Ela confirma apenas que o processo HTTP está ativo; não verifica o banco.

## Migração inicial (após configurar PostgreSQL)

Revise o schema antes de gerar a migração:

```bash
npm run prisma:migrate:dev -- --name initial
```

Nunca comite `.env`, credenciais ou URLs que contenham senhas. Não execute migrações em produção sem revisão, backup testado, plano de reversão e pipeline controlado.

## Próximos passos obrigatórios

1. Provisionar PostgreSQL gerenciado com TLS, backups e restauração testada.
2. Revisar e versionar migrações.
3. Implementar autenticação e autorização antes de qualquer endpoint de dados.
4. Criar testes unitários, integração, abuso e segurança.
5. Implantar em homologação com dados sintéticos.
6. Fazer revisão independente antes de qualquer dado pessoal.

O schema é inicial e não representa uma avaliação de impacto à proteção de dados. Campos sensíveis, narrativas e geolocalização não devem ser adicionados sem finalidade, base legal, controles e retenção definidos.
