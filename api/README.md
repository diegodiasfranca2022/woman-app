# WOMAN API — base inicial

Backend separado em NestJS/Node.js. Este diretório contém apenas uma fundação técnica.

## Estado

Implementado:
- bootstrap NestJS;
- cabeçalhos HTTP de segurança com Helmet;
- CORS por allowlist de ambiente;
- validação global de DTOs;
- limitação básica de requisições;
- endpoint público `GET /v1/health`;
- primeiro rascunho de schema Prisma para PostgreSQL.

Ainda NÃO implementado:
- autenticação, sessões, recuperação de conta ou MFA;
- conexão com banco, migrações e backups;
- criação ou consulta de usuárias/ocorrências;
- autorização por função e isolamento multiusuário;
- notificações, localização ou encaminhamento de emergência;
- integrações com órgãos públicos, prestadores ou pagamentos;
- observabilidade, suporte e operação de plantão.

Não conecte o app de produção a esta API ainda e não envie dados reais.

## Requisitos locais

- Node.js 20 ou superior
- npm

## Executar o endpoint de saúde

```bash
cp .env.example .env
npm install
npm run build
npm run start:dev
```

A rota de saúde é `GET http://localhost:3000/v1/health`.

## Próximos passos obrigatórios

1. Configurar PostgreSQL gerenciado e segredos em cofre de ambiente.
2. Adicionar Prisma Client, migrações revisadas e política de backup.
3. Implementar autenticação e autorização antes de qualquer endpoint de dados.
4. Criar testes unitários, integração, abuso e segurança.
5. Implantar em homologação com dados sintéticos.
6. Fazer revisão independente antes de qualquer dado pessoal.

O schema é inicial e não representa uma avaliação de impacto à proteção de dados. Campos sensíveis, narrativas e geolocalização não devem ser adicionados sem finalidade, base legal, controles e retenção definidos.
