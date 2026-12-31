# Architecture and Orchestration

## Design goals
- Evidence-grounded answers from approved knowledge only.
- AI reasoning separated from deterministic authorization and routing.
- Traceability from inbound event to evidence, decision and delivery.
- Safe failure on unavailable models, retrieval, database or delivery adapters.
- Tenant isolation and human control for high-impact actions.

## Workflow sequence
1. Receive a support webhook; verify signature, timestamp, size and content type.
2. Validate tenant, schema and idempotency key; normalize message.
3. Persist request, correlation ID and status.
4. Invoke Classification Agent.
5. Invoke Knowledge Retrieval Agent with tenant and permission filters.
6. Run Policy & Risk Evaluator.
7. If critical, escalate. Otherwise invoke Response Synthesis Agent using evidence only.
8. Deterministic gate validates JSON, citations, source status, policy flags, confidence and duplicate-send state.
9. Route to approved delivery, human review, escalation or safe decline.
10. Append audit event and operational metrics.

## Agent contracts
Classification returns category, intent, urgency, sentiment, locale, risk hints and calibrated confidence. Retrieval returns approved source IDs, titles, versions, excerpts and relevance. Policy evaluation returns flags and mandatory-review conditions. Synthesis returns draft, citation IDs, unsupported-claim flag, confidence and handoff reason.

## Decision policy
AUTO_SEND only if schema passes, sources are current and authorized, citations resolve to retrieved source IDs, evidence coverage passes, no mandatory-review flag exists, and configured thresholds are met. Confidence alone is never authorization.

HUMAN_REVIEW for weak or conflicting evidence, low confidence, sensitive topics or actions requiring authority. ESCALATE for critical incidents, suspected compromise or defined urgent events. SAFE_DECLINE for prohibited or unauthorized requests.

## Failure handling
- Model timeout: bounded retry, then review.
- Retrieval unavailable/empty: no factual answer; queue for review.
- Invalid JSON: one constrained repair attempt, then hold.
- Rate limit: exponential backoff with jitter and retry cap.
- Delivery timeout: reconcile provider state before retry.
- Database unavailable: stop; do not send untracked answers.
- Exhausted retries: dead-letter and alert.

## Multi-tenancy
Enforce tenant and document ACL filters in retrieval and database access layers, not only in prompts. Test cross-tenant isolation. Do not enable multi-tenant production use before those tests pass.
