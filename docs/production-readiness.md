# Production readiness and remaining environment work

## Repository deliverables
- Integrated support workflow: classification, embeddings, tenant-filtered retrieval, policy gates, grounded drafting, citation validation, PostgreSQL state/review/audit persistence and safe responses.
- Separate authenticated knowledge ingestion workflow.
- Self-hosted Compose baseline: n8n, PostgreSQL, Qdrant and Ollama.
- Database schema, Qdrant initialization, synthetic tests and runbooks.

## Environment-specific go-live work
1. Generate secrets; configure TLS, DNS, firewall and reverse proxy.
2. Import workflows into target n8n and bind credentials.
3. Pull models and measure quality, latency and capacity on actual hardware.
4. Create Qdrant collection with exact embedding dimensions and ingest reviewed knowledge.
5. Enforce verified tenant identity at ingress and bind knowledge-admin credentials to explicit tenant authorization.
6. Add authenticated human-review UI/queue and reviewer authorization.
7. Run integration, adversarial, tenant-isolation, load, backup-restore and disaster-recovery tests.
8. Review retention, privacy, legal obligations and security controls.

**Status:** Production-oriented implementation baseline, not a deployed or certified production service. Do not route real customer traffic until all go-live gates are evidenced.
