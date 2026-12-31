# Multi-Agent AI Support

**Advanced, source-grounded customer-support orchestration with n8n, specialized AI agents, deterministic controls and human escalation.**

> **Development status:** An integrated n8n demonstration workflow is now included. It has been structurally validated as JSON, but has not yet been imported or end-to-end tested in the user's n8n instance. It is not a production deployment or compliance certification.

## Mission
Build a traceable support orchestration system for request classification, permission-aware knowledge retrieval, evidence-grounded responses, policy enforcement, confidence checks, human escalation and operational visibility.

**Core engineering principle:** AI agents interpret and draft; deterministic workflow logic controls validation and routing.

## Integrated n8n workflow

Start with [workflows/01-multi-agent-ai-support-complete.json](workflows/01-multi-agent-ai-support-complete.json). This single 16-node workflow includes:
- Webhook ingress, request validation and normalization
- AI classification agent
- Static demonstration knowledge retrieval
- Deterministic policy and risk evaluation
- Human-review routing
- AI response-synthesis agent
- Deterministic source-citation and confidence gate
- Safe webhook responses for invalid, review, provider-error and validated-draft outcomes

Follow [workflows/01-setup-and-validation.md](workflows/01-setup-and-validation.md) to import and configure the workflow. Use [test-data/workflow-smoke-tests.json](test-data/workflow-smoke-tests.json) for synthetic tests.

**Important boundaries:** The included knowledge base is a small static demo dataset, not a live vector database or tenant-aware knowledge service. The workflow returns a validated draft; it does not send customer messages, create helpdesk tickets, persist audit events to PostgreSQL or provide a complete production human-review queue. Those capabilities require additional implementation, credentials and end-to-end testing.

## Architecture
```mermaid
flowchart TD
 A[Webhook] --> B[Validate and normalize]
 B --> C[Classification Agent]
 C --> D[Knowledge Retrieval]
 D --> E[Policy and Risk Gate]
 E --> F{Human review required?}
 F -->|Yes| G[Review response]
 F -->|No| H[Response Synthesis Agent]
 H --> I[Confidence and Citation Gate]
 I --> J{Validated?}
 J -->|Yes| K[Validated draft response]
 J -->|No| G
```

## Specialist components

| Component | Responsibility | Authority |
|---|---|---|
| Classification Agent | Intent, category, urgency, sentiment and language | Advisory |
| Knowledge Retrieval Agent | Approved source excerpts | Read-only |
| Policy & Risk Evaluator | Sensitive/high-impact detection and review flags | Advisory; deterministic policy overrides |
| Response Synthesis Agent | Draft answers grounded in evidence | Draft only |
| Validation Gate | Schema, citations and confidence threshold | Deterministic |
| Human Reviewer | Approve, edit, reject or escalate | Human authority |
| Orchestrator | Sequencing and routing | Workflow control |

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
- `test-data/` — synthetic fixtures and workflow smoke tests.
- `workflows/` — n8n workflow exports and implementation status.

## Technology direction
n8n orchestration; PostgreSQL state and audit; approved vector/hybrid knowledge retrieval; LLM provider credentials stored in n8n; least-privilege helpdesk/CRM adapters; and a human approval queue. Vendor integrations are not claimed complete until implemented and tested.

## Security and portfolio integrity
- Configure credentials inside n8n; never commit secrets.
- Use synthetic data and sanitized screenshots.
- Enforce tenant authorization and document-level access controls before production.
- Clearly distinguish planned, implemented and tested capabilities.
- Publish real execution evidence and reproducible test results only after running them.
- Never fabricate client outcomes, metrics, reviews, certifications or compliance status.
- Do not label an untested workflow enterprise-ready or production-ready.

## Definition of done
A production candidate must pass [docs/testing.md](docs/testing.md), including duplicate-event handling, unsupported-question escalation, citation validation, prompt-injection resistance, tenant isolation and delivery-failure recovery. The current integrated demo is not yet at that stage.

## License
MIT. See [LICENSE](LICENSE).
