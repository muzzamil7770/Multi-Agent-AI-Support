# Multi-Agent AI Support & Knowledge Intelligence

**Advanced self-hosted support automation with specialist AI agents, tenant-scoped knowledge retrieval, deterministic safety gates, PostgreSQL auditability and human escalation.**

> **Status:** Production-oriented implementation baseline. It is not yet deployed, imported or end-to-end validated in the owner's environment. It is not a certified or live production service.

## Included
- Main integrated support workflow: authenticated webhook, validation, basic redaction, idempotency persistence, Ollama classification/embeddings, tenant/status-filtered Qdrant retrieval, policy gates, grounded response synthesis, citation/confidence validation, PostgreSQL state/audit persistence and safe responses.
- Separate authenticated knowledge-ingestion workflow.
- Self-hosted Docker Compose stack: n8n, PostgreSQL, Qdrant and Ollama.
- Database schema, Qdrant initialization, synthetic test matrix and operational runbooks.

## Architecture
```mermaid
flowchart TD
 A[Authenticated webhook] --> B[Validate and redact]
 B --> C[PostgreSQL idempotency]
 C --> D[Classification agent - Ollama]
 D --> E[Query embedding - Ollama]
 E --> F[Qdrant tenant-scoped retrieval]
 F --> G[Deterministic policy gate]
 G -->|Review| H[PostgreSQL review + audit]
 G -->|Eligible| I[Grounded response agent]
 I --> J[Deterministic citation/confidence gate]
 J -->|Pass| K[Persist validated draft]
 J -->|Fail| H
 K --> L[Return draft - not auto-send]
```

## Quick start
1. Read [production deployment](docs/production-deployment.md).
2. Copy `deployment/.env.production.example` to a private `.env`; generate unique secrets.
3. Start services with Docker Compose from the deployment directory.
4. Initialize the Qdrant 768-dimensional collection and pull Ollama models.
5. Apply `database/schema.sql`.
6. Import both workflows and bind Header Auth and PostgreSQL credentials.
7. Ingest reviewed knowledge and execute the full test matrix before activation.

## Safety model
AI does not issue refunds, change permissions, perform destructive actions or send customer messages. It drafts only. Critical/security/high-impact indicators, missing evidence, model failures or failed validation route to review. Tenant isolation depends on verified identity and must be enforced at ingress and every retrieval boundary.

## Important limits
Regex redaction is not complete DLP. Sample policy rules are not a complete compliance engine. Confidence is model-supplied, not calibrated. Human review persistence exists, but a secure reviewer UI/queue and reviewer identity provider must be integrated. Test on your target n8n version; node credentials are placeholders.

## Portfolio integrity
Use [test matrix](test-data/production-test-matrix.json), [portfolio evidence checklist](docs/portfolio-evidence.md) and [readiness gates](docs/production-readiness.md). Publish only real n8n execution screenshots with secrets and personal data hidden. Never claim deployment, certifications, customer outcomes or test results not demonstrated.

## License
MIT.
