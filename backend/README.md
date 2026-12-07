# WOMAN API — backend em evolução

Esta pasta contém a API HTTP do projeto, separada do aplicativo Flutter.

## Requisitos

- Node.js 20.11 ou superior
- npm
- Docker com Docker Compose para PostgreSQL local, ou PostgreSQL 16 compatível

## Executar em ambiente local

1. Entre na pasta: `cd backend`.
2. Copie `.env.example` para `.env`.
3. Inicie o banco: `docker compose up -d postgres`.
4. Instale: `npm install`.
5. Gere o cliente: `npm run db:generate`.
6. Crie a migração: `npm run db:migrate:dev -- --name initial_schema`.
7. Inicie: `npm run start:dev`.
8. Verifique `GET http://localhost:3000/api/v1/health`.

## Endpoints desta base

- `GET /api/v1/health`: API e conexão PostgreSQL.
- `POST /api/v1/auth/register`: cadastro inicial. Armazena senha com Argon2id e cria conta PENDING.
- `POST /api/v1/auth/login`: login de contas ACTIVE; emite JWT com validade de 15 minutos.
- `GET /api/v1/auth/me`: exemplo de rota protegida, exige `Authorization: Bearer <token>`.

O cadastro não ativa a conta. O login recusa contas PENDING, SUSPENDED ou DELETED. A ativação administrativa e a confirmação de e-mail ainda precisam de fluxo seguro próprio. O JWT é um token de acesso curto; rotação e revogação de sessões ainda não foram implementadas.

## Configuração

Além de `DATABASE_URL`, configure `JWT_ACCESS_SECRET` com segredo aleatório de alta entropia, com pelo menos 32 caracteres. O valor no `.env.example` é exclusivamente local e demonstrativo; nunca o use em hospedagem. Segredos de produção devem ficar em um gerenciador de segredos, nunca no GitHub.

## Modelo inicial

- `users`: e-mail, telefone opcional, hash de senha, papel e estado da conta.
- `user_profiles`: nome de exibição e localização administrativa opcional.
- `refresh_tokens`: estrutura reservada para sessões renováveis.
- `audit_logs`: metadados mínimos de ações, sem conteúdo livre de ocorrência.

## Limites e privacidade

Esta base não está pronta para receber dados reais. Confirmação de e-mail, recuperação de senha, rate limiting, MFA para funções administrativas, gestão/revogação de sessões, proteção contra abuso, testes automatizados e revisão independente ainda são necessários.

Dados de ocorrência, localização precisa, documentos, contatos de confiança e informações de saúde não fazem parte do schema inicial. Exigirão minimização, criptografia, controles de acesso, política de retenção, avaliação de impacto e revisão jurídica/LGPD.

## Operação real de proteção

A API não envia SOS, não aciona polícia, SAMU ou outros serviços, não rastreia localização e não oferece monitoramento 24/7. Integrações futuras dependem de autorização, canal oficial ou contratual, testes, contingência e validação jurídica e técnica.