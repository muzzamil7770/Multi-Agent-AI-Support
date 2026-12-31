# n8n Workflow Package

| Workflow | Responsibility | Current status |
|---|---|---|
| 00-ingress-starter | Minimal webhook, normalization and request validation | Importable starter |
| 01-multi-agent-ai-support-complete | Single-workflow orchestration: ingress, classification, demo knowledge retrieval, policy/risk gate, response synthesis, citation/confidence validation and human-review responses | Importable integrated demo; requires credential setup and live testing |
| 01-setup-and-validation.md | Import, credential configuration, safety boundaries and test instructions | Documentation |
| 01-orchestrator through 08-error-handler | Detailed modular architecture and future production decomposition | Specifications; not separate executable exports |

## Recommended entry point

Import `01-multi-agent-ai-support-complete.json` for the integrated demonstration. Follow `01-setup-and-validation.md` and run the synthetic cases in `../test-data/workflow-smoke-tests.json`.

The integrated workflow uses two OpenAI API calls and a small static demo knowledge base embedded in a Code node. It returns validated drafts or routes requests to human review; it does not automatically send replies or persist audit records. Replace the demo retrieval layer with an authenticated, tenant-scoped knowledge source and add your ticketing, review-queue and audit integrations before production.

Configure credentials inside n8n. Never commit API keys or customer data to workflow JSON or GitHub.
