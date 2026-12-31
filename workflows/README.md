# n8n Workflow Package

| Workflow | Responsibility | Current status |
|---|---|---|
| 00-ingress-starter | Webhook, normalization and request validation | Starter export |
| 01-orchestrator | Correlation, state and agent sequencing | Specification |
| 02-classification-agent | Structured classification | Prompt/contract |
| 03-knowledge-retrieval-agent | ACL-scoped knowledge retrieval | Specification |
| 04-policy-risk-evaluator | Risk and policy flags | Specification |
| 05-response-synthesis-agent | Evidence-grounded response draft | Prompt/contract |
| 06-validation-decision-gate | Schema, citations and routing | Specification |
| 07-human-review | Approval/edit/reject/escalation | Specification |
| 08-error-handler | Retries, dead-letter and alerting | Specification |

Only the ingress starter is an importable workflow export at this stage. Remaining workflows need provider-specific node configuration and implementation/testing.

Import using n8n Workflows → Import from File. Configure credentials inside n8n; never place secrets in workflow JSON.
