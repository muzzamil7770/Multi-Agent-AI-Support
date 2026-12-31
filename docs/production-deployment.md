# Production deployment runbook

## Scope
Self-hosted baseline: n8n, PostgreSQL/pgvector, Qdrant and Ollama. This is not a managed service or certification. Compose binds n8n to loopback; put it behind a TLS reverse proxy before remote access.

## Prerequisites
Linux server, Docker Engine/Compose, encrypted persistent storage and off-host backups; adequate CPU/RAM for local models; DNS/TLS reverse proxy. Expose only HTTPS. Never expose PostgreSQL, Qdrant or Ollama publicly.

## Install
1. Copy `deployment/.env.production.example` to `deployment/.env`; replace every CHANGE_ME value with unique high-entropy secrets.
2. Set `N8N_HOST`, `N8N_PROTOCOL=https` and `WEBHOOK_URL=https://YOUR_DOMAIN/` after reverse proxy setup.
3. From repository root run `docker compose --env-file deployment/.env -f deployment/docker-compose.yml up -d`.
4. Pull `llama3.1:8b` and `nomic-embed-text` using `docker compose --env-file deployment/.env -f deployment/docker-compose.yml exec ollama ollama pull MODEL`.
5. Initialize Qdrant collection using `deployment/init-qdrant.sh` from a trusted network context.
6. Apply `database/schema.sql` using PostgreSQL application credentials.
7. Import both workflows and bind Header Auth and PostgreSQL credentials.
8. Keep workflows inactive until synthetic test matrix passes.

## Required controls
TLS, verified tenant identity, tenant-specific authorization at ingress/retrieval, per-tenant rate limits, idempotency/replay protection, authenticated human review, PII controls, retention/deletion, encrypted backups, bounded model retries/timeouts, monitoring, alerting, dependency pinning, vulnerability scans and restore drills.

## Known limits
A shared Header Auth credential does not establish tenant identity. Main workflow uses caller-provided tenant_id for Qdrant filtering; production must map authenticated principal to tenant at trusted gateway or use per-tenant credentials/workflows. Knowledge ingestion likewise requires an admin credential mapped to allowed tenant. Do not expose directly to untrusted clients without this layer.

Regex redaction is not complete DLP. Model confidence is not calibrated. Review table is not a reviewer UI. No customer delivery connector is included; outputs are drafts only.

## Rollback
Disable workflows, preserve audit evidence, restore known-good DB/Qdrant backup if needed, roll back pinned images/workflow exports, then run smoke tests. Record versions, security review, backup-restore result, test evidence, SLO, incident owner and rollback owner before go-live.
