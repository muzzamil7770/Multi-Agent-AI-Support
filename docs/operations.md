# Operations and Deployment

## Environments
Keep development, staging and production isolated with separate credentials, databases, webhook URLs and knowledge indexes. Never test destructive actions against live customer systems.

## n8n conventions
Use descriptive node names and versioned workflow exports. Keep credentials out of exports. Configure timeouts, bounded retries, error workflows and execution retention. Avoid storing unnecessary full payloads. Test imports against the target n8n/node versions.

## Observability
Carry a correlation ID across all stages. Record stage, status, duration, retry count, provider error class and decision route. Redact message content and PII. Alert on critical escalations, provider failures, queue backlog and database faults.

## Recovery
Use exponential backoff with jitter for transient failures. Do not retry authorization/validation failures as transient. Dead-letter exhausted events. Reconcile ambiguous delivery outcomes before retry. Document replay with idempotency and rollback to last known-good export.

## Release checklist
- [ ] Secrets stored outside Git.
- [ ] Database migrations and backup tested.
- [ ] Tenant and permission filters verified.
- [ ] Synthetic test matrix passed.
- [ ] Human review and escalation paths tested.
- [ ] Error workflow and alerts tested.
- [ ] Retention and redaction configured.
- [ ] Workflow exports scanned for secrets.
- [ ] Rollback and incident runbooks reviewed.
- [ ] Release evidence recorded.
