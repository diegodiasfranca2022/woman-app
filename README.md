# WOMAN

Aplicativo multiplataforma de apoio à proteção e segurança, em português brasileiro.

## Estado atual — protótipo em evolução

O repositório contém uma interface Flutter demonstrativa, documentação e uma API em construção. **Ainda não é um serviço de proteção operacional nem está pronto para uso público.**

- O SOS é demonstrativo: não envia alertas, não chama serviços públicos e não substitui canais oficiais de emergência.
- A API tem rota de saúde, cadastro inicial, login JWT de curta duração e uma rota protegida de perfil.
- Cadastro cria conta PENDING; não há confirmação de e-mail nem ativação automática.
- Não há notificações de socorro, localização compartilhada, pagamentos ou repasses operacionais.
- Não informe dados pessoais ou ocorrências reais nesta versão. Em emergência real, procure diretamente os canais oficiais de emergência da sua região.

## Identidade visual

- Rosa blush: #F6DDE5
- Rosa antigo: #C78398
- Vinho: #702D49
- Rosé gold: #C6A06A

## Desenvolvimento

Requisitos: Flutter estável, Dart compatível e Android SDK. iOS exige macOS com Xcode.

```bash
flutter create . --platforms=android,ios,web
flutter pub get
flutter analyze
flutter test
```

## Documentação

- [Arquitetura e roteiro de produção](docs/ARQUITETURA_E_ROTEIRO_DE_PRODUCAO.md)
- [Checklist de segurança e privacidade](docs/SEGURANCA_E_PRIVACIDADE_CHECKLIST.md)
- [Regras financeiras e contratuais](docs/financial_and_contract_rules.md)
- [Contrato da API financeira](docs/ETAPA_18_API_FINANCEIRA_E_INTEGRACAO.md)
- [Schema financeiro PostgreSQL](docs/ETAPA_18_SCHEMA_FINANCEIRO_POSTGRESQL.sql)
- [Backend e instruções](backend/README.md)

## Etapas registradas

- Etapas 17–18: regras financeiras, contrato da API e schema financeiro.
- Etapa 19: base NestJS e rota de saúde.
- Etapa 20: PostgreSQL/Prisma.
- Etapa 21: cadastro inicial com hash Argon2id, validação e auditoria.
- Etapas 22–23: login JWT de curta duração e rota protegida de perfil.

## Antes do lançamento

Ainda faltam confirmação de e-mail, recuperação de conta, gestão de sessões, autorização completa, banco hospedado, testes, notificações, integrações formalmente autorizadas, operação de atendimento e contingência, pagamentos, monitoramento, revisão jurídica/LGPD e homologação em aparelhos reais e lojas.

Nunca commitar senhas, tokens ou segredos. O código atual é uma base de desenvolvimento, não um serviço ativo de proteção.