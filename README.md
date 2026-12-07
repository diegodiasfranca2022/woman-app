# WOMAN

Aplicativo multiplataforma de apoio à proteção e segurança, em português brasileiro.

## Estado atual — protótipo em evolução

O repositório contém uma interface Flutter demonstrativa, documentação e uma API em construção. **Ainda não é um serviço de proteção operacional nem está pronto para uso público.**

No estado atual:
- SOS é demonstrativo: não envia alertas, não chama serviços públicos e não substitui canais oficiais de emergência.
- A API tem rota de saúde e cadastro inicial; não há login nem confirmação de e-mail.
- Não há notificações de socorro, compartilhamento real de localização, pagamentos ou repasses operacionais.
- Não informe dados pessoais ou de ocorrências reais nesta versão. Em uma emergência real, procure diretamente os canais oficiais de emergência da sua região.

## Identidade visual

- Rosa blush: #F6DDE5
- Rosa antigo: #C78398
- Vinho: #702D49
- Rosé gold: #C6A06A

## Requisitos de desenvolvimento

- Flutter estável e Dart compatível
- Android SDK para builds Android
- Xcode em macOS para builds iOS

Para gerar projetos de plataforma a partir do código Flutter:

```bash
flutter create . --platforms=android,ios,web
flutter pub get
flutter analyze
flutter test
```

iOS só pode ser compilado e assinado em macOS com Xcode. Publicação exige contas e credenciais próprias da pessoa ou organização responsável.

## Documentação

- [Arquitetura e roteiro de produção](docs/ARQUITETURA_E_ROTEIRO_DE_PRODUCAO.md)
- [Checklist de segurança e privacidade](docs/SEGURANCA_E_PRIVACIDADE_CHECKLIST.md)
- [Regras financeiras e contratuais](docs/financial_and_contract_rules.md)
- [Contrato da API financeira](docs/ETAPA_18_API_FINANCEIRA_E_INTEGRACAO.md)
- [Schema financeiro PostgreSQL](docs/ETAPA_18_SCHEMA_FINANCEIRO_POSTGRESQL.sql)
- [Documentação do backend](backend/README.md)

## Etapas registradas

- Etapas 17–18: regras financeiras, contrato de API e schema financeiro documentados.
- Etapa 19: base NestJS e rota de saúde.
- Etapa 20: schema PostgreSQL/Prisma e ambiente local.
- Etapa 21: cadastro inicial com hash Argon2id, validação de dados e auditoria mínima.

## Critério para lançamento

Antes de receber dados reais ou divulgar o WOMAN como serviço ativo, será necessário implementar e testar autenticação completa, banco de dados hospedado, autorização, notificações, integrações autorizadas, atendimento e contingência, pagamentos, monitoramento e suporte. Também serão necessárias revisão jurídica e de privacidade, testes em aparelhos reais, materiais de loja e aprovação das plataformas.

Nunca armazenar senhas, chaves, tokens ou credenciais neste repositório.