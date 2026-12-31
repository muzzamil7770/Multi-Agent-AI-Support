# Operations

n8n orchestrates workflows; PostgreSQL stores request state, idempotency, reviews and audit; Qdrant stores tenant-tagged vectors; Ollama runs chat and embedding models.

- Keep data services on a private Docker network.
- Expose n8n only through TLS reverse proxy and authenticated ingress.
- Monitor failed executions, database health/storage, Qdrant availability, Ollama latency/memory and webhook response times.
- Use bounded retries and alert on exhausted retries. Do not blindly replay non-idempotent delivery actions.
- Back up PostgreSQL and Qdrant volumes; perform restore drills.
- Prune execution payloads according to documented retention.
- Pin container versions and test upgrades in staging.
- Rotate credentials and review access quarterly.

Incident response: disable workflows, preserve audit evidence, rotate compromised secrets, restore known-good state, replay only idempotent requests and document corrective actions.
