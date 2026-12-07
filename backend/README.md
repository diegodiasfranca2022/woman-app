# WOMAN API — backend em evolução

API HTTP separada do aplicativo Flutter.

## Requisitos e execução local

- Node.js 20.11 ou superior, npm e Docker Compose.
- Copie `.env.example` para `.env`; inicie o PostgreSQL com `docker compose up -d postgres`.
- Execute `npm install`, `npm run db:generate`, `npm run db:migrate:dev -- --name initial_schema` e `npm run start:dev`.
- Health check: `GET http://localhost:3000/api/v1/health`.

## Endpoints implementados na base

- `GET /api/v1/health`: verifica API e conexão PostgreSQL.
- `POST /api/v1/auth/register`: cadastro com hash Argon2id; conta criada como PENDING.
- `POST /api/v1/auth/login`: login apenas de contas ACTIVE; JWT de acesso com validade de 15 minutos.
- `GET /api/v1/auth/me`: rota protegida por Bearer token.

## Segurança adicionada

- Validação global de DTOs, removendo campos extras e rejeitando payloads não previstos.
- Helmet e CORS por lista explícita de origens.
- Limite global inicial de 30 requisições por minuto por identidade/IP, via Throttler. Ajustar após testes de carga e configurar proxy confiável corretamente antes de produção.
- Segredo JWT validado no ambiente, nunca usar o valor demonstrativo do arquivo de exemplo em hospedagem.
- Senhas com Argon2id; papel USER definido no servidor, nunca aceito do cliente.
- Registro mínimo de auditoria.

## Próximas tarefas obrigatórias

Confirmação de e-mail, envio por provedor real, recuperação de senha, ativação segura, rotação/revogação de sessões, autorização por recurso, MFA para administração, proteção antiabuso distribuída, testes automatizados, observabilidade e revisão independente ainda não estão completos.

O schema reserva tokens de ação com hash, finalidade, validade e uso único para confirmação de e-mail/recuperação. **Não existe envio de e-mail nem endpoint funcional para esses fluxos nesta etapa.** A migração correspondente ainda precisa ser gerada e aplicada.

Dados de ocorrência, localização precisa, documentos, contatos de confiança e dados de saúde não fazem parte do schema inicial. Não use dados reais nesta versão.

## Limites operacionais

A API não envia SOS, não aciona polícia, SAMU ou outros serviços, não rastreia localização e não oferece monitoramento 24/7. Integrações futuras dependem de autorização, canal oficial/contratual, testes, contingência e validação jurídica e técnica. Esta base não está pronta para produção.