# WOMAN

Aplicativo multiplataforma de apoio à proteção e segurança, em português brasileiro.

## Estado atual

Esta é a primeira base executável da interface Flutter. O botão SOS desta versão é demonstrativo: **não envia alertas, não chama serviços públicos e não substitui os canais oficiais de emergência**.

## Identidade visual

- Rosa blush: #F6DDE5
- Rosa antigo: #C78398
- Vinho: #702D49
- Rosé gold: #C6A06A

## Requisitos

- Flutter estável instalado
- Dart compatível com a versão do Flutter

## Executar

```bash
flutter pub get
flutter run
```

## Telas adicionadas ao protótipo

- Cadastro e perfil demonstrativos, sem envio ou armazenamento de dados.
- Acesso demonstrativo com campos desativados; não recebe credenciais.
- Classificação e histórico fictício de ocorrências.
- Rede de apoio, contatos de confiança e governança.
- Gestão demonstrativa de prestadores e painel administrativo/financeiro.

## Próximas etapas

1. Definir e configurar o provedor de autenticação e os ambientes de desenvolvimento/teste/produção.
2. Implementar confirmação de e-mail, recuperação de conta, proteção contra abuso e autorização no servidor.
3. Criar backend e banco de dados com regras de acesso e trilhas de auditoria.
4. Revisar LGPD, contratos, segurança e fluxos de emergência antes de qualquer operação real.
5. Testar Android, iOS, acessibilidade, segurança e funcionamento offline.

Nunca armazenar senhas, chaves ou credenciais neste repositório.
