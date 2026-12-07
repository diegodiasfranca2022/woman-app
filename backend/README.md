# WOMAN API — backend em evolução

Esta pasta contém a API HTTP do projeto, separada do aplicativo Flutter.

## Requisitos

- Node.js 20.11 ou superior
- npm
- Docker com Docker Compose para o PostgreSQL local, ou PostgreSQL 16 compatível

## Executar em ambiente local de desenvolvimento

1. Entre na pasta: `cd backend`.
2. Copie `.env.example` para `.env`.
3. Inicie o banco: `docker compose up -d postgres`.
4. Instale dependências: `npm install`.
5. Gere o cliente: `npm run db:generate`.
6. Crie a migração inicial: `npm run db:migrate:dev -- --name initial_schema`.
7. Inicie: `npm run start:dev`.
8. Verifique `GET http://localhost:3000/api/v1/health`.

O endpoint de saúde verifica a API e a conexão com o banco. Não monitora ocorrências nem confirma entrega de alertas.

## Endpoints implementados nesta base

- `GET /api/v1/health`: verificação básica da API e do PostgreSQL.
- `POST /api/v1/auth/register`: cadastro inicial, com e-mail, senha e nome de exibição opcional.

O cadastro armazena a senha somente como hash Argon2id, normaliza o e-mail e cria a conta com estado `PENDING`. A API não aceita que o cliente escolha o papel/perfil de acesso. O retorno não inclui hash de senha.

### Limites da autenticação

A confirmação de e-mail, login, emissão/rotação de tokens, encerramento de sessões, recuperação de senha, bloqueio progressivo e autorização por função ainda não estão implementados. Como a conta fica `PENDING`, este endpoint sozinho não concede acesso autenticado. Não use o cadastro com dados pessoais reais nesta fase de desenvolvimento.

## Modelo inicial do banco

- `users`: e-mail, telefone opcional, hash de senha, papel e estado da conta.
- `user_profiles`: nome de exibição e localização administrativa opcional.
- `refresh_tokens`: estrutura reservada para tokens armazenados como hash.
- `audit_logs`: metadados mínimos de ações, sem conteúdo livre de ocorrência.

Dados de ocorrência, localização precisa, documentos, contatos de confiança e informações de saúde não fazem parte deste schema inicial. Exigirão desenho separado, minimização, criptografia, controles de acesso, política de retenção e avaliação de impacto à privacidade.

## Produção — bloqueada

A implementação atual é uma base de desenvolvimento, não um serviço pronto para receber usuários. Antes de produção, exigir confirmação de e-mail, testes automatizados, limitação de requisições, política de senha e recuperação, gestão de sessão, autorização, monitoramento, revisão de segurança, revisão jurídica e avaliação LGPD.

As credenciais do Docker Compose são exclusivamente locais e demonstrativas. Não as reutilize em hospedagem ou produção. Nunca commite segredos, chaves ou tokens.

## Operação real de proteção

A API não envia SOS, não aciona polícia, SAMU ou outros serviços, não rastreia localização e não oferece monitoramento 24/7. Qualquer integração futura depende de canal oficial/contratual, autorização, testes, contingência e validação jurídica e técnica.