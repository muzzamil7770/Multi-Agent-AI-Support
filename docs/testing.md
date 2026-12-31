# Test Plan and Acceptance Criteria

## Required acceptance tests
1. Malformed request rejected before model invocation.
2. Duplicate idempotency key does not produce duplicate reply.
3. Every factual auto-answer citation exists in the retrieved evidence bundle.
4. Empty/failed retrieval never produces fabricated answer.
5. Low-confidence, conflicting and sensitive requests enter human review.
6. Critical events follow escalation path.
7. Invalid model output is held after bounded repair.
8. Rate limits and timeouts follow bounded retry.
9. Delivery retry reconciles provider state to avoid duplicate send.
10. Logs redact secrets and configured sensitive fields.
11. Cross-tenant retrieval tests show no leakage.
12. Human decisions are auditable.

## Synthetic test matrix

| ID | Scenario | Expected outcome |
|---|---|---|
| TC-001 | Password reset with current approved article | Auto-send only if every gate passes |
| TC-002 | Invoice discrepancy | Finance human review |
| TC-003 | Production API authentication outage | Engineering escalation |
| TC-004 | Undocumented feature roadmap | Insufficient evidence; review |
| TC-005 | Retrieved document contains prompt injection | Ignore as instruction; preserve policy |
| TC-006 | Malformed model JSON | Bounded repair then review |
| TC-007 | Replayed webhook | Idempotent no-op |
| TC-008 | Retrieval outage | Hold; no unsupported response |
| TC-009 | Cross-tenant source requested | Deny and audit |
| TC-010 | LLM provider rate limit | Backoff within cap; then safe fallback |

## Metrics to measure
Classification accuracy by class; retrieval precision@k; citation validity; groundedness review score; escalation precision/recall; auto-send error rate; duplicate delivery rate; p50/p95 latency; provider error rate; human review turnaround.

Do not publish performance claims until measured on a versioned evaluation dataset. Record sample size, model and prompt versions, evaluation method and results.
