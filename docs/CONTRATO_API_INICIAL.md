# WOMAN — contrato inicial da API

Versão do contrato: 0.1.0 (planejamento).

## Regras gerais

- Prefixo: `/v1`.
- JSON em UTF-8.
- Autenticação futura: tokens de curta duração e rotação/revogação; ainda não implementada.
- Toda rota de dados deverá aplicar autorização no servidor, não apenas na interface.
- Identificadores públicos não devem revelar dados pessoais.
- Nunca retornar relato de ocorrência, localização ou dados de conta em logs comuns.

## Disponível no scaffold

### GET /v1/health

Resposta 200:

```json
{
  "status": "ok",
  "service": "woman-api",
  "environment": "development"
}
```

Esta rota apenas informa que o processo HTTP está respondendo. Não indica que banco, notificações, equipe de atendimento ou encaminhamentos estejam operacionais.

## Rotas planejadas — não implementadas

| Método | Rota | Finalidade |
|---|---|---|
| POST | /v1/auth/register | Solicitar criação de conta |
| POST | /v1/auth/login | Autenticar |
| POST | /v1/auth/logout | Revogar sessão |
| GET | /v1/me | Consultar perfil mínimo |
| POST | /v1/occurrences | Registrar ocorrência após autenticação |
| GET | /v1/occurrences | Consultar ocorrências próprias |
| GET | /v1/support-services | Consultar diretório de apoio |
| POST | /v1/partner-applications | Solicitar credenciamento |

Nenhuma dessas rotas deve ser considerada disponível até implementação, testes e documentação de autorização.

## Modelo futuro de estados de encaminhamento

- `DRAFT`: preparação local, sem envio.
- `SUBMITTED`: servidor recebeu a solicitação.
- `DISPATCH_PENDING`: encaminhamento aguardando integração autorizada.
- `DISPATCH_ACCEPTED`: destinatário confirmou aceitação técnica.
- `DISPATCH_FAILED`: envio falhou; mostrar alternativa direta.
- `CLOSED`: fluxo encerrado com histórico auditável.

Não usar textos como “ajuda a caminho” sem confirmação humana/operacional apropriada. Uma resposta HTTP 200 do WOMAN não comprova que um serviço externo recebeu ou aceitou um alerta.
