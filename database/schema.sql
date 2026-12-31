-- Development reference schema. Add migrations, roles, RLS and retention before production.
CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE IF NOT EXISTS support_requests (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 request_id TEXT NOT NULL,
 tenant_id TEXT NOT NULL,
 conversation_id TEXT,
 channel TEXT NOT NULL,
 message_redacted TEXT NOT NULL,
 status TEXT NOT NULL DEFAULT 'received',
 idempotency_key TEXT,
 correlation_id UUID NOT NULL DEFAULT gen_random_uuid(),
 created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
 updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
 UNIQUE(tenant_id,request_id)
);
CREATE UNIQUE INDEX IF NOT EXISTS ux_support_idempotency ON support_requests(tenant_id,idempotency_key) WHERE idempotency_key IS NOT NULL;
CREATE INDEX IF NOT EXISTS ix_support_tenant_created ON support_requests(tenant_id,created_at DESC);

CREATE TABLE IF NOT EXISTS knowledge_sources (
 id TEXT PRIMARY KEY,
 tenant_id TEXT NOT NULL,
 title TEXT NOT NULL,
 source_uri TEXT,
 version TEXT NOT NULL,
 content_hash TEXT,
 status TEXT NOT NULL DEFAULT 'approved',
 updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS ix_knowledge_tenant_status ON knowledge_sources(tenant_id,status);

CREATE TABLE IF NOT EXISTS support_evidence (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 request_id UUID NOT NULL REFERENCES support_requests(id) ON DELETE CASCADE,
 source_id TEXT NOT NULL REFERENCES knowledge_sources(id),
 excerpt_redacted TEXT NOT NULL,
 relevance_score NUMERIC(6,5),
 created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS support_decisions (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 request_id UUID NOT NULL REFERENCES support_requests(id) ON DELETE CASCADE,
 decision TEXT NOT NULL CHECK(decision IN ('AUTO_SEND','HUMAN_REVIEW','ESCALATE','SAFE_DECLINE')),
 reason_codes TEXT[] NOT NULL DEFAULT '{}',
 confidence NUMERIC(4,3),
 prompt_version TEXT,
 model_name TEXT,
 created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS support_audit_events (
 id BIGSERIAL PRIMARY KEY,
 request_id UUID REFERENCES support_requests(id) ON DELETE SET NULL,
 tenant_id TEXT NOT NULL,
 correlation_id UUID,
 event_type TEXT NOT NULL,
 actor_type TEXT NOT NULL CHECK(actor_type IN ('system','agent','human','integration')),
 actor_ref TEXT,
 details JSONB NOT NULL DEFAULT '{}'::jsonb,
 created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS ix_audit_tenant_created ON support_audit_events(tenant_id,created_at DESC);
