# WOMAN — Etapa 18: contrato da API financeira

Este documento define o contrato de integração para uma futura API. Não representa endpoints ativos nem autorização para movimentar dinheiro.

## Princípios
- O servidor é a fonte de verdade para preço, comissão, status, reembolso e repasse.
- O app nunca informa ao servidor que um pagamento foi aprovado; essa confirmação vem do provedor por webhook autenticado.
- Valores monetários trafegam como inteiros em centavos e moeda ISO (BRL).
- Cada operação mutável recebe chave de idempotência única.
- O cliente nunca recebe segredos do provedor nem credenciais administrativas.
- O catálogo e a cotação devem ser confirmados novamente no servidor antes da contratação.

## Endpoints planejados (v1)
| Método | Rota | Finalidade |
|---|---|---|
| GET | /v1/catalog/services | Listar serviços ativos e suas condições |
| GET | /v1/catalog/services/{serviceId} | Consultar detalhes, cobertura e preço |
| POST | /v1/orders/quotes | Gerar cotação temporária |
| POST | /v1/orders | Criar pedido com cotação válida |
| GET | /v1/orders/{orderId} | Consultar status e resumo |
| POST | /v1/orders/{orderId}/cancel-requests | Solicitar cancelamento |
| POST | /v1/orders/{orderId}/refund-requests | Solicitar análise de reembolso |
| GET | /v1/me/transactions | Consultar histórico financeiro do titular |
| GET | /v1/providers/me/settlements | Consultar repasses do próprio prestador |
| GET | /v1/admin/finance/summary | Indicadores para função financeira autorizada |
| GET | /v1/admin/finance/transactions | Consulta administrativa com filtros e auditoria |

## Exemplo de cotação
```json
{
  "serviceId": "service_demo",
  "quantity": 1,
  "currency": "BRL"
}
```

Resposta esperada (exemplo fictício):
```json
{
  "quoteId": "quote_demo",
  "currency": "BRL",
  "grossAmountCents": 10000,
  "commissionAmountCents": 1000,
  "providerAmountCents": 9000,
  "expiresAt": "2026-12-06T23:00:00Z",
  "termsVersion": "2026-01"
}
```

A taxa e o preço devem ser calculados no servidor a partir do contrato vigente. O cliente apenas apresenta a divisão retornada e solicita confirmação expressa.

## Segurança e autorização
- OAuth/OIDC ou mecanismo equivalente, tokens curtos e rotação segura.
- RBAC no servidor: usuário, prestador, suporte, financeiro e administrador; negar por padrão.
- Prestadores só consultam seus próprios pedidos e repasses.
- Dados de ocorrência não devem ser incluídos em payload financeiro.
- MFA e dupla aprovação para alteração de comissão, reembolso excepcional e liberação manual de repasse.
- Rate limiting, validação de esquema, proteção contra enumeração e logs sem dados sensíveis.
- Chaves de idempotência associadas ao usuário, endpoint e hash do corpo; rejeitar reutilização com corpo diferente.

## Webhooks de pagamento
1. Validar assinatura criptográfica e timestamp conforme documentação do provedor.
2. Rejeitar eventos fora da janela permitida e IDs já processados.
3. Persistir o evento recebido antes de processar.
4. Processar em transação de banco com chave única do evento.
5. Atualizar status e ledger de forma atômica.
6. Conciliar periodicamente com a API do provedor.
7. Tratar eventos fora de ordem sem regredir status.
8. Nunca confiar em redirecionamento do navegador/app como prova de pagamento.

## Fluxo de pedido
- Cotação válida → pedido criado como awaitingPayment.
- Sessão de pagamento criada no provedor; o WOMAN armazena apenas identificadores não sensíveis.
- Webhook confirmado → paid.
- Conclusão do serviço e condições contratuais satisfeitas → elegível para liquidação.
- Repasse confirmado pelo provedor → registrar evento de payout.
- Reembolso/chargeback → evento compensatório no ledger, sem apagar histórico.

## Respostas de erro
Usar códigos estáveis: VALIDATION_ERROR, QUOTE_EXPIRED, TERMS_CHANGED, PAYMENT_PENDING, PAYMENT_FAILED, FORBIDDEN, NOT_FOUND, RATE_LIMITED e IDEMPOTENCY_CONFLICT. Não expor detalhes internos ou dados de outras pessoas.

## Critérios de aceite
- Testes de webhook inválido, repetido, atrasado e fora de ordem.
- Testes de idempotência em pedido, cancelamento, reembolso e repasse.
- Testes de autorização horizontal/vertical.
- Conciliação diária com relatório de divergências.
- Simulação de falha do provedor sem marcar pagamento como aprovado.
- Revisão jurídica, tributária, de segurança e do contrato com o provedor antes de produção.
