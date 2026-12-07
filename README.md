# WOMAN

Aplicativo multiplataforma de apoio à proteção e segurança, em português brasileiro.

## Estado atual — protótipo em evolução

O repositório contém interface Flutter demonstrativa, documentação e API em construção. **Ainda não é serviço de proteção operacional nem está pronto para uso público.**

- SOS demonstrativo: não envia alertas, não chama serviços públicos e não substitui canais oficiais de emergência.
- API: saúde, cadastro inicial, login JWT curto, rota protegida de perfil e limite inicial de requisições.
- Cadastro cria conta PENDING; confirmação de e-mail ainda não está conectada.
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
- Etapa 19: base NestJS e health check.
- Etapa 20: PostgreSQL/Prisma.
- Etapa 21: cadastro Argon2id.
- Etapas 22–23: login JWT e rota protegida.
- Etapa 24 (fundação): tokens de ação de conta com hash/validade/uso único e limite inicial de requisições.

## Antes do lançamento

Faltam confirmação e envio de e-mail, recuperação de conta, gestão de sessões, autorização completa, migrações/testes, banco hospedado, notificações, integrações formalmente autorizadas, atendimento e contingência, pagamentos, monitoramento, revisão jurídica/LGPD e homologação em aparelhos reais e lojas.

Nunca commitar senhas, tokens ou segredos. O código atual é uma base de desenvolvimento, não um serviço ativo de proteção.