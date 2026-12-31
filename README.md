# Multi-Agent AI Support

**Advanced, source-grounded customer-support orchestration with n8n, specialized AI agents, deterministic controls and human escalation.**

> **Development status:** Repository foundation and workflow starter. The complete multi-agent system is not yet implemented or end-to-end tested. This is not a production deployment or compliance certification.

## Mission
Build a traceable support orchestration system for request classification, permission-aware knowledge retrieval, evidence-grounded responses, policy enforcement, confidence checks, human escalation and operational visibility.

**Core engineering principle:** AI agents interpret and draft; deterministic workflow logic controls authorization, validation and routing.

## Architecture
```mermaid
flowchart TD
 A[Webhook / support channel] --> B[Ingress validation]
 B --> C[Normalize + idempotency]
 C --> D[Orchestrator]
 D --> E[Classification Agent]
 D --> F[Knowledge Retrieval Agent]
 E --> G[Policy & Risk Evaluator]
 F --> H[Response Synthesis Agent]
 G --> H
 H --> I[Deterministic validation gate]
 I --> J{Decision}
 J -->|Grounded + allowed| K[Approved delivery]
 J -->|Uncertain / sensitive| L[Human review]
 J -->|Critical| M[Escalation]
 K --> N[Audit + metrics]
 L --> N
 M --> N
```

## Specialist components

| Component | Responsibility | Authority |
|---|---|---|
| Classification Agent | Intent, category, urgency, sentiment and language | Advisory |
| Knowledge Retrieval Agent | Approved, permission-scoped sources and excerpts | Read-only |
| Policy & Risk Evaluator | Sensitive/high-impact detection and review flags | Advisory; deterministic policy overrides |
| Response Synthesis Agent | Draft answers grounded in evidence | Draft only |
| Validation Gate | Schema, citations, evidence coverage, policy and confidence | Deterministic |
| Human Reviewer | Approve, edit, reject or escalate | Human authority |
| Orchestrator | State, sequencing, retries, idempotency and routing | Workflow control |

Agents cannot independently issue refunds, change permissions, access unauthorized tenant data or perform irreversible actions.

## Repository map
- `docs/architecture.md` — architecture, sequence and decision policy.
- `docs/agents.md` — detailed agent responsibilities, prompts and contracts.
- `docs/security.md` — trust boundaries, privacy, secrets and threat controls.
- `docs/testing.md` — acceptance criteria and synthetic test matrix.
- `docs/operations.md` — deployment, monitoring, retry and recovery.
- `schemas/` — request and agent-output JSON contracts.
- `prompts/` — versioned prompt templates.
- `database/` — PostgreSQL reference schema.
- `test-data/` — synthetic fixtures.
- `workflows/` — n8n workflow exports and implementation status.

## Technology direction
n8n orchestration; PostgreSQL state and audit; approved vector/hybrid knowledge retrieval; LLM provider credentials stored in n8n; least-privilege helpdesk/CRM adapters; and a human approval queue. Vendor integrations are not claimed complete until implemented and tested.

## Quick start
1. Read the architecture, agent and security documentation.
2. Copy `.env.example` to `.env`; use local values only. Never commit `.env`.
3. Set `POSTGRES_PASSWORD`, then run `docker compose up -d postgres`.
4. Apply `database/schema.sql` to a development database.
5. Import `workflows/00-ingress-starter.json` into n8n and test with synthetic data.
6. Configure credentials inside n8n and implement remaining workflow adapters.
7. Complete the test matrix before customer-facing delivery.

The included n8n export is an ingress-validation starter, not the complete agent chain.

## Fiverr portfolio integrity
This project is intended as credible technical proof for advanced automation engineering. Claims must match implementation:
- Clearly distinguish planned, implemented and tested capabilities.
- Use synthetic data and sanitized screenshots.
- Publish real execution evidence and reproducible test results only after running them.
- Never fabricate client outcomes, metrics, reviews, certifications or compliance status.
- Define bounded scope, assumptions, dependencies, support and handover.
- Do not label an untested workflow enterprise-ready or production-ready.

## Engineering standards
Reliability: bounded retries, timeouts, dead-letter handling and delivery reconciliation.
Integrity: schema validation, idempotency and source-ID verification.
AI safety: constrained outputs, prompt-injection boundaries and human review.
Security: least privilege, PII minimization, secret isolation and tenant scoping.
Operations: correlation IDs, redacted logs, metrics, alerting and rollback.
Documentation: architecture, setup, test evidence and handover.

## Definition of done
A release candidate must pass [docs/testing.md](docs/testing.md), including duplicate-event handling, unsupported-question escalation, citation validation, prompt-injection resistance, tenant isolation and delivery-failure recovery.

## License
MIT. See [LICENSE](LICENSE).
