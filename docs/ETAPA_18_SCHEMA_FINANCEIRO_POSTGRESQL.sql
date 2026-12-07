-- WOMAN / Etapa 18
-- RASCUNHO DE MIGRACAO: revisar com engenharia, seguranca e contabilidade antes de aplicar.
-- PostgreSQL. Nenhuma credencial ou dado pessoal real deve ser inserido neste arquivo.

CREATE TABLE IF NOT EXISTS service_orders (
  id UUID PRIMARY KEY,
  user_id UUID NOT NULL,
  provider_id UUID NOT NULL,
  service_id UUID NOT NULL,
  currency CHAR(3) NOT NULL DEFAULT 'BRL',
  gross_amount_cents BIGINT NOT NULL CHECK (gross_amount_cents >= 0),
  commission_basis_points INTEGER NOT NULL
    CHECK (commission_basis_points BETWEEN 0 AND 10000),
  commission_amount_cents BIGINT NOT NULL CHECK (commission_amount_cents >= 0),
  provider_amount_cents BIGINT NOT NULL CHECK (provider_amount_cents >= 0),
  status TEXT NOT NULL CHECK (status IN (
    'awaiting_payment', 'paid', 'in_progress', 'completed', 'cancelled',
    'refund_pending', 'partially_refunded', 'refunded', 'disputed'
  )),
  terms_version TEXT NOT NULL,
  quote_id UUID NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  CHECK (gross_amount_cents = commission_amount_cents + provider_amount_cents)
);

CREATE INDEX IF NOT EXISTS idx_service_orders_user_created
  ON service_orders (user_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_service_orders_provider_created
  ON service_orders (provider_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_service_orders_status_created
  ON service_orders (status, created_at);

-- Idempotency keys prevent duplicate order/payment/refund operations.
CREATE TABLE IF NOT EXISTS api_idempotency_keys (
  id BIGSERIAL PRIMARY KEY,
  actor_id UUID NOT NULL,
  endpoint TEXT NOT NULL,
  idempotency_key TEXT NOT NULL,
  request_hash TEXT NOT NULL,
  response_status INTEGER,
  response_body JSONB,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  expires_at TIMESTAMPTZ NOT NULL,
  UNIQUE (actor_id, endpoint, idempotency_key)
);

-- Store provider event identifiers to reject duplicate webhook deliveries.
CREATE TABLE IF NOT EXISTS payment_provider_events (
  id BIGSERIAL PRIMARY KEY,
  provider_name TEXT NOT NULL,
  external_event_id TEXT NOT NULL,
  event_type TEXT NOT NULL,
  payload_digest TEXT NOT NULL,
  received_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  processed_at TIMESTAMPTZ,
  processing_status TEXT NOT NULL DEFAULT 'received'
    CHECK (processing_status IN ('received', 'processed', 'failed', 'ignored')),
  UNIQUE (provider_name, external_event_id)
);

-- Append-only financial journal. Corrections are new compensating entries.
CREATE TABLE IF NOT EXISTS financial_ledger (
  id UUID PRIMARY KEY,
  order_id UUID NOT NULL REFERENCES service_orders(id),
  entry_type TEXT NOT NULL CHECK (entry_type IN (
    'payment_captured', 'commission_accrued', 'provider_payable_accrued',
    'refund_issued', 'chargeback', 'provider_payout', 'payout_reversed',
    'adjustment'
  )),
  amount_cents BIGINT NOT NULL CHECK (amount_cents >= 0),
  currency CHAR(3) NOT NULL DEFAULT 'BRL',
  external_reference TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  created_by UUID,
  note_code TEXT
);

CREATE INDEX IF NOT EXISTS idx_financial_ledger_order_created
  ON financial_ledger (order_id, created_at);

CREATE TABLE IF NOT EXISTS provider_settlements (
  id UUID PRIMARY KEY,
  provider_id UUID NOT NULL,
  currency CHAR(3) NOT NULL DEFAULT 'BRL',
  amount_cents BIGINT NOT NULL CHECK (amount_cents >= 0),
  status TEXT NOT NULL CHECK (status IN (
    'pending_review', 'approved', 'submitted', 'paid', 'failed', 'reversed'
  )),
  external_payout_reference TEXT,
  approved_by UUID,
  approved_at TIMESTAMPTZ,
  paid_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_provider_settlements_provider_created
  ON provider_settlements (provider_id, created_at DESC);

-- Production hardening required:
-- 1. Use separate DB roles; app role must not UPDATE/DELETE financial_ledger.
-- 2. Grant ledger INSERT only through a restricted service/stored procedure.
-- 3. Enable row-level security for tenant-scoped access where appropriate.
-- 4. Keep webhook raw payloads out of logs; store only what is strictly required.
-- 5. Add retention, backup, encryption, monitoring and audited migration process.
-- 6. Validate amounts, commission arithmetic and allowed transitions server-side.
-- 7. Add foreign keys to the actual identity/provider/service tables after schema alignment.
