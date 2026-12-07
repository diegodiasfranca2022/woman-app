# WOMAN

Aplicativo multiplataforma de apoio à proteção e segurança, em português brasileiro.

## Estado atual — protótipo em evolução

O repositório contém uma interface Flutter demonstrativa e documentação de arquitetura, segurança e preparação para lançamento. **Ainda não é um serviço de proteção operacional nem está pronto para uso público.**

No protótipo atual:
- SOS é apenas demonstrativo: não envia alertas, não chama serviços públicos e não substitui os canais oficiais de emergência.
- Cadastro, autenticação, perfil, histórico, contatos, credenciamento, administração e financeiro não estão conectados a um backend real.
- Não há banco de dados operacional, notificações de socorro, compartilhamento real de localização, pagamentos ou repasses.
- Os dados e valores exibidos em painéis são fictícios ou mantidos somente durante a demonstração.

Não informe dados pessoais ou de ocorrências reais nesta versão. Em uma emergência real, procure diretamente os canais oficiais de emergência da sua região.

## Identidade visual

- Rosa blush: #F6DDE5
- Rosa antigo: #C78398
- Vinho: #702D49
- Rosé gold: #C6A06A

## Requisitos de desenvolvimento

- Flutter estável
- Dart compatível com a versão do Flutter
- Android Studio/SDK para builds Android
- Xcode em macOS para builds iOS

## Gerar pastas nativas e web

O repositório mantém o código Dart como base. Para gerar os projetos de plataforma localmente:

```bash
flutter create . --platforms=android,ios,web
```

Para incluir também desktop depois de validar os requisitos específicos:

```bash
flutter create . --platforms=android,ios,web,windows,macos,linux
```

iOS só pode ser compilado e assinado em macOS com Xcode. Publicação exige contas e credenciais próprias da pessoa ou organização responsável.

## Executar e validar

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

O workflow do GitHub Actions executa análise estática, teste de interface e builds de verificação para web e Android; em macOS, verifica a compilação iOS sem assinatura. Builds de CI não equivalem a homologação de segurança, aprovação de loja ou prontidão operacional.

## Documentação

- [Arquitetura e roteiro de produção](docs/ARQUITETURA_E_ROTEIRO_DE_PRODUCAO.md)
- [Checklist de segurança, privacidade e operação](docs/SEGURANCA_E_PRIVACIDADE_CHECKLIST.md)
- [Regras financeiras e contratuais — Etapa 17](docs/financial_and_contract_rules.md)
- [Contrato da API financeira — Etapa 18](docs/ETAPA_18_API_FINANCEIRA_E_INTEGRACAO.md)
- [Esquema financeiro PostgreSQL — Etapa 18](docs/ETAPA_18_SCHEMA_FINANCEIRO_POSTGRESQL.sql)

## Critério para lançamento

Antes de receber dados reais ou divulgar o WOMAN como serviço ativo, ainda será necessário implementar e testar backend, autenticação, banco de dados, autorização, notificações, integrações autorizadas, atendimento/contingência, pagamentos, monitoramento e suporte. Também será necessária revisão jurídica e de privacidade, testes em aparelhos reais, materiais e declarações das lojas e aprovação das plataformas.

Nunca armazenar senhas, chaves, tokens ou credenciais neste repositório.

## Backend inicial — Etapa 19

- [Documentação da API inicial](backend/README.md)
- [Código-fonte do backend](backend/src/main.ts)

A API inicial oferece somente uma rota de saúde. Cadastro, autenticação, banco de dados e integrações ainda não estão implementados.

## Banco de dados — Etapa 20

- [Configuração e modelo PostgreSQL/Prisma](backend/README.md)
- [Schema inicial do banco](backend/prisma/schema.prisma)
- [Ambiente PostgreSQL local](backend/docker-compose.yml)

O schema é inicial e não implementa cadastro/login nem processamento de ocorrências. Credenciais do ambiente local são demonstrativas e não devem ser reutilizadas em produção.
