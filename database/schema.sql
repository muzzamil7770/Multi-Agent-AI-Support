CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE TABLE IF NOT EXISTS support_requests (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), tenant_id TEXT NOT NULL, request_id TEXT NOT NULL,
 idempotency_key TEXT NOT NULL, channel TEXT NOT NULL, message_redacted TEXT NOT NULL,
 status TEXT NOT NULL CHECK(status IN ('RECEIVED','PROCESSING','HUMAN_REVIEW','DRAFT_READY','RESOLVED','FAILED')),
 classification JSONB NOT NULL DEFAULT '{}'::jsonb, decision JSONB NOT NULL DEFAULT '{}'::jsonb,
 response_draft TEXT, correlation_id UUID NOT NULL DEFAULT gen_random_uuid(),
 created_at TIMESTAMPTZ NOT NULL DEFAULT now(), updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
 UNIQUE(tenant_id,request_id), UNIQUE(tenant_id,idempotency_key)
);
CREATE INDEX IF NOT EXISTS ix_support_requests_tenant_time ON support_requests(tenant_id,created_at DESC);
CREATE TABLE IF NOT EXISTS knowledge_documents (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), tenant_id TEXT NOT NULL, source_key TEXT NOT NULL,
 title TEXT NOT NULL, content TEXT NOT NULL, status TEXT NOT NULL DEFAULT 'approved',
 version INTEGER NOT NULL DEFAULT 1, content_hash TEXT NOT NULL, created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
 updated_at TIMESTAMPTZ NOT NULL DEFAULT now(), UNIQUE(tenant_id,source_key,version)
);
CREATE INDEX IF NOT EXISTS ix_knowledge_tenant_status ON knowledge_documents(tenant_id,status);
CREATE TABLE IF NOT EXISTS support_evidence (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), support_request_id UUID NOT NULL REFERENCES support_requests(id) ON DELETE CASCADE,
 document_id UUID REFERENCES knowledge_documents(id), excerpt TEXT NOT NULL, score DOUBLE PRECISION NOT NULL,
 created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS support_reviews (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), support_request_id UUID NOT NULL REFERENCES support_requests(id) ON DELETE CASCADE,
 tenant_id TEXT NOT NULL, status TEXT NOT NULL DEFAULT 'PENDING' CHECK(status IN ('PENDING','APPROVED','REJECTED','ESCALATED')),
 assigned_to TEXT, reviewer_id TEXT, reviewer_note TEXT, approved_response TEXT, created_at TIMESTAMPTZ NOT NULL DEFAULT now(), reviewed_at TIMESTAMPTZ
);
CREATE INDEX IF NOT EXISTS ix_reviews_tenant_status ON support_reviews(tenant_id,status,created_at);
CREATE TABLE IF NOT EXISTS support_audit_events (
 id BIGSERIAL PRIMARY KEY, tenant_id TEXT NOT NULL, support_request_id UUID REFERENCES support_requests(id) ON DELETE SET NULL,
 correlation_id UUID, event_type TEXT NOT NULL, actor_type TEXT NOT NULL CHECK(actor_type IN ('system','agent','human','integration')),
 actor_ref TEXT, details JSONB NOT NULL DEFAULT '{}'::jsonb, created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS ix_audit_tenant_time ON support_audit_events(tenant_id,created_at DESC);
