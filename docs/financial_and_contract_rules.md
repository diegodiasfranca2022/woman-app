# WOMAN — Regras financeiras e contratuais (Etapa 17)

## 1. Princípios do produto
- A proteção essencial e os recursos básicos de segurança permanecem gratuitos.
- Premium e serviços particulares são opcionais, separados da proteção essencial.
- Nenhuma cobrança pode ser condição para acessar orientações de emergência ou recursos essenciais.
- O aplicativo não deve prometer resposta de autoridades, prestadores ou serviços externos.
- A disponibilidade, preço, escopo e limitações de cada serviço devem ser apresentados antes da contratação.

## 2. Formação do preço e comissão
Cada contratação deve registrar uma fotografia imutável dos termos aceitos:
- identificador do serviço, usuário e prestador;
- preço total em centavos de BRL;
- percentual de comissão do WOMAN em pontos-base (100 pontos-base = 1%);
- valor destinado ao WOMAN e valor bruto devido ao prestador;
- versão dos termos, data/hora do aceite e política de cancelamento aplicável.

A taxa deve ser definida por categoria/contrato e exibida ao prestador antes de sua adesão. Não alterar retroativamente a taxa de uma contratação já confirmada.

## 3. Ciclo financeiro
Estados previstos:
1. awaitingPayment — aguardando confirmação do meio de pagamento;
2. paid — pagamento confirmado pelo provedor de pagamentos;
3. inProgress — serviço iniciado;
4. completed — serviço concluído e elegível para conciliação;
5. cancelled — cancelado conforme os termos;
6. refundPending / partiallyRefunded / refunded — reembolso solicitado ou concluído;
7. disputed — contestação ou chargeback em análise.

O status paid só pode ser atribuído após confirmação autenticada do provedor de pagamentos. Nunca confiar apenas no retorno visual do aplicativo.

## 4. Cancelamentos e reembolsos
- Exibir previamente prazos, condições, valores e canal de atendimento.
- Registrar solicitação, motivo, responsável, data/hora, valor e resultado.
- Não apagar a contratação original: registrar eventos financeiros compensatórios no ledger.
- Aplicar a política contratual e os direitos legais do consumidor; a regra técnica não substitui a legislação.
- Reembolsos parciais devem usar a taxa registrada na compra original e respeitar os valores efetivamente recebidos/repassados.
- Chargebacks devem bloquear repasses ainda não liquidados quando permitido pelo contrato e pelo provedor, com trilha de auditoria.

## 5. Repasse ao prestador
- Manter saldo a pagar separado de saldo disponível.
- Liberar repasse somente após conciliação, cumprimento dos critérios contratuais e validação antifraude.
- Guardar identificador externo do pagamento/repasse, comprovante, data e situação.
- Nunca armazenar número completo de cartão, CVV ou credenciais bancárias sensíveis no app.
- Prever conciliação diária e tratamento de falhas/repetições por chave de idempotência.

## 6. Contratos e cadastro de prestadores
Antes de ativar um prestador, exigir análise documental e aceite eletrônico de:
- identidade e dados empresariais aplicáveis;
- escopo, área atendida, horários e limites do serviço;
- preço, comissão, calendário de repasse e documentos fiscais;
- regras de cancelamento, reembolso, reclamações e responsabilidade;
- privacidade, segurança da informação e tratamento de dados;
- proibição de alegações enganosas e de se apresentar como órgão público ou serviço oficial sem autorização.

A aprovação deve manter responsável, checklist, evidências, versão contratual e histórico. Casos de risco ou documentação inconsistente exigem revisão humana.

## 7. Privacidade, segurança e auditoria
- Aplicar minimização de dados, controle de acesso por função, criptografia em trânsito e em repouso e retenção definida.
- Dados de ocorrência e localização não devem ser compartilhados com prestadores por padrão; compartilhar somente o estritamente necessário, com base legal adequada e transparência.
- Registrar acesso administrativo e alterações de status/valores.
- Separar dados operacionais de ocorrência dos registros financeiros sempre que possível.
- Definir processo de atendimento a titulares, incidentes e solicitações de exclusão/retificação.

## 8. Limites desta versão
Esta etapa implementa apenas modelos e cálculos locais. Ainda NÃO existe:
- cobrança real, split de pagamento ou repasse bancário;
- contrato juridicamente validado ou assinatura eletrônica;
- verificação documental automatizada;
- conexão com autoridades, centrais de emergência ou prestadores;
- garantia de atendimento ou monitoramento humano 24 horas.

Antes de produção, validar contratos, tributação, enquadramento empresarial, consumidor, LGPD, segurança e integrações com profissionais habilitados e provedores autorizados. Testar sandbox, webhooks assinados, idempotência, conciliação e cenários de reembolso/chargeback antes de habilitar pagamentos reais.
