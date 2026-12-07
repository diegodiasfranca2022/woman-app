# WOMAN API — base inicial

Esta pasta contém o primeiro serviço HTTP do projeto, separado do aplicativo Flutter.

## Requisitos

- Node.js 20.11 ou superior
- npm

## Executar localmente

1. Entre nesta pasta: `cd backend`
2. Instale as dependências: `npm install`
3. Copie `.env.example` para `.env` e ajuste as origens autorizadas.
4. Inicie em desenvolvimento: `npm run start:dev`
5. Verifique: `GET http://localhost:3000/api/v1/health`

A rota de saúde confirma apenas que o processo HTTP responde. Não monitora ocorrências nem confirma que qualquer alerta foi recebido por terceiros.

## O que esta etapa entrega

- NestJS com prefixo versionado `/api/v1`.
- Cabeçalhos de segurança via Helmet.
- CORS com lista explícita de origens.
- Validação de variáveis de ambiente.
- Endpoint simples de saúde.

## Ainda não implementado

Autenticação, cadastro, perfis, permissões, PostgreSQL, trilha de auditoria, notificações, pagamentos, integração com serviços públicos/privados e tratamento de ocorrências. Não envie dados reais ou sensíveis para esta API inicial.

## Antes de produção

Adicionar limites de requisição, logs sem dados pessoais, gestão de segredos, HTTPS, observabilidade, testes automatizados, política de retenção, backup e recuperação. Fazer revisão independente de segurança e privacidade. Configurar CORS somente com domínios efetivamente controlados pelo projeto.

A API não deve ser anunciada como serviço de proteção operacional até que as integrações, a operação humana de contingência e os testes necessários estejam concluídos.
