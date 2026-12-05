# WOMAN — Etapa 20: arquitetura de autenticação e autorização

## Decisão desta etapa

O WOMAN não armazenará senhas diretamente na própria API. A autenticação deverá usar um provedor de identidade compatível com OpenID Connect (OIDC), com Authorization Code + PKCE para os aplicativos móveis. A escolha do fornecedor e a contratação ficam pendentes de avaliação de custo, região de processamento, contrato, suporte, exportação/portabilidade e requisitos LGPD.

A API NestJS atuará como servidor de recursos: validará tokens de acesso emitidos pelo provedor, verificará emissor, audiência, assinatura, validade e escopos, e aplicará autorização em cada recurso. Um usuário autenticado não terá acesso automático a qualquer ocorrência.

## Fluxos previstos

1. Cadastro/login no provedor OIDC por fluxo seguro do sistema; nunca coletar senha em formulário próprio do WOMAN.
2. Confirmação de e-mail/telefone conforme risco e finalidade, sem usar SMS como único fator para ações administrativas.
3. Aplicativo recebe tokens pelo fluxo PKCE; tokens não devem ser gravados em armazenamento comum ou logs.
4. API valida token e converte o identificador estável do emissor em identidade interna.
5. Autorização é aplicada no servidor para cada operação e para cada registro, verificando titularidade e papel.
6. Revogação, encerramento de sessão e recuperação de conta devem seguir os mecanismos do provedor e procedimentos documentados.

## Requisitos mínimos de segurança

- OIDC com Authorization Code + PKCE; proibir fluxo implícito e credenciais embutidas no app.
- Access tokens curtos; refresh tokens com rotação e detecção de reutilização, quando suportado.
- Verificação criptográfica de assinatura e claims (issuer, audience, exp, nbf); não aceitar token apenas decodificado.
- MFA obrigatório para administradores e operadores; privilégio mínimo e contas individuais.
- Papéis separados: usuária, prestador, analista de credenciamento, suporte e administradora.
- Autorização por recurso no backend; nunca confiar em ID enviado pelo aplicativo.
- Rate limit por IP e identidade, proteção contra enumeração de contas e mensagens de erro sem revelar existência de usuário.
- Segredos somente em cofre de segredos; rotação e auditoria de acesso.
- Não registrar tokens, senhas, códigos de recuperação, conteúdo de ocorrências ou dados pessoais desnecessários.
- Testes de acesso cruzado entre contas, escalonamento de privilégio, revogação e expiração.

## Regras de privacidade e operação

- Definir controlador, operadores, finalidades, bases legais, prazos de retenção e canal de direitos dos titulares antes do piloto.
- Coletar apenas os dados necessários; separar dados de autenticação dos dados operacionais.
- Formalizar contratos com o provedor e avaliar transferências internacionais, suboperadores e localização de dados.
- Criar processo de resposta a incidentes e avaliação de impacto quando aplicável.
- Não usar dados reais para desenvolvimento, demonstração ou testes; usar dados sintéticos.

## Não implementado / bloqueios

Esta etapa documenta a arquitetura, não habilita login. Ainda não há provedor escolhido, credenciais OIDC, validação de JWT, cadastro real, recuperação de conta, MFA, papéis operacionais ou testes de segurança. Não criar endpoints de login improvisados nem liberar endpoints de dados até implementar e testar todas essas proteções.

## Critérios para escolher o provedor

Comparar pelo menos dois provedores considerando: custo total, disponibilidade no Brasil, OIDC/PKCE, MFA, passkeys, proteção contra abuso, logs/auditoria, exportação e exclusão, suporte, SLA, contrato de tratamento de dados, suboperadores e transferência internacional. Registrar a decisão técnica e jurídica antes de integrar.
