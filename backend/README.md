# WOMAN API — base inicial com PostgreSQL

Esta pasta contém o serviço HTTP separado do aplicativo Flutter.

## Requisitos

- Node.js 20.11 ou superior
- npm
- Docker com Docker Compose (para o banco local), ou PostgreSQL 16 compatível

## Executar localmente

1. Entre nesta pasta: `cd backend`.
2. Copie `.env.example` para `.env`.
3. Inicie o banco local: `docker compose up -d postgres`.
4. Instale dependências: `npm install`.
5. Gere o cliente: `npm run db:generate`.
6. Crie a primeira migração: `npm run db:migrate:dev -- --name initial_schema`.
7. Inicie a API: `npm run start:dev`.
8. Verifique `GET http://localhost:3000/api/v1/health`.

O endpoint deve retornar status da API e disponibilidade do banco. Se o banco estiver indisponível, responde HTTP 503. Esse endpoint não monitora ocorrências nem confirma que alertas chegaram a terceiros.

## Modelo inicial

- `users`: e-mail normalizado pela aplicação, telefone opcional, hash de senha, papel e estado da conta.
- `user_profiles`: nome de exibição e localização administrativa opcional.
- `refresh_tokens`: somente hash do token, validade e revogação.
- `audit_logs`: metadados mínimos de ações, sem campo livre para conteúdo de ocorrência.

A aplicação deverá normalizar e-mail antes de persistir. Nunca armazenar senha ou token em texto puro. O hash de senha deverá usar algoritmo apropriado para senhas, como Argon2id, com parâmetros revisados antes de produção.

## Limites desta etapa

O schema não significa que cadastro, login, recuperação de senha ou autorização já estejam implementados. Não existem ainda endpoints de usuário. Dados de ocorrência, localização precisa, documentos, contatos de confiança e informações de saúde não fazem parte deste schema inicial e exigirão desenho separado, minimização, criptografia, controles de acesso, política de retenção e avaliação de impacto à privacidade.

As credenciais do Docker Compose são exclusivamente locais e demonstrativas. Não as reutilize em hospedagem ou produção.

## Produção

Usar segredo forte gerenciado fora do repositório, TLS, rede privada para o banco, usuário SQL com privilégio mínimo, backups criptografados e testados, migrações revisadas, monitoramento, limitação de requisições, auditoria protegida contra alteração e revisão independente de segurança e LGPD.
