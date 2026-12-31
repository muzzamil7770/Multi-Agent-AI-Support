# Complete workflow — import and configure

File: `01-multi-agent-ai-support-complete.json`

## What this workflow does

A single n8n workflow with 16 nodes:

1. Webhook ingress and request normalization
2. Input validation
3. AI classification agent (OpenAI Chat Completions)
4. Classification output normalization
5. Approved demo knowledge-base retrieval
6. Deterministic policy/risk evaluation
7. Human-review routing
8. AI response-synthesis agent (OpenAI Chat Completions)
9. Deterministic citation and confidence gate
10. Webhook responses for invalid, review, approved-draft and provider-error outcomes

It returns a **validated draft**, not an automatically sent customer reply. Connect a helpdesk/send node only after you implement and test your own human-approval process.

## Import

1. In n8n, open **Workflows → Import from File**.
2. Select `01-multi-agent-ai-support-complete.json`.
3. Save the imported workflow.
4. Keep it inactive while configuring credentials and testing.

## Configure OpenAI credentials

Both HTTP Request agent nodes reference a placeholder credential named **OpenAI Header Auth**.

1. Create an n8n **Header Auth** credential.
2. Header name: `Authorization`
3. Header value: `Bearer YOUR_OPENAI_API_KEY`
4. Save the credential securely.
5. Open both nodes named **Agent 1 — Classification** and **Agent 4 — Grounded Response Synthesis** and select the credential you created. If n8n reports the imported placeholder credential as missing, replace it with your saved credential in each node.
6. The model is configured as `gpt-4o-mini`. Change it only after validating compatibility with JSON response mode.

Never paste an API key into workflow code, node expressions, GitHub, screenshots, or test payloads.

## Test endpoint

The Webhook node path is `multi-agent-support` and accepts POST JSON.

Example:
```json
{
  "request_id": "demo-1001",
  "tenant_id": "demo-tenant",
  "customer_id": "demo-customer",
  "channel": "web",
  "locale": "en",
  "message": "I forgot my password. How can I reset it?"
}
```

Use the **Test URL** first. Activate the workflow only after the test cases pass. Do not send real customer data during initial testing.

## Expected behavior

- Password-reset question: may return a grounded draft if the classification and evidence checks pass.
- Invoice/refund, security, critical incident, sensitive-data, destructive-action or unsupported question: routed to human review.
- Missing or oversized message: HTTP 400.
- OpenAI/provider error: returns a review-safe response; it does not send an answer.
- Low confidence, missing citations, or unknown source IDs: fails closed to human review.

## Important implementation boundaries

- The included knowledge base is a small **static demonstration dataset embedded in the retrieval Code node**. It is not a production vector database, tenant-aware knowledge connector, or live company knowledge base.
- Tenant/customer IDs are normalized for demonstration. Before production, enforce tenant authorization at the ingress and retrieval layers; do not trust caller-supplied tenant IDs.
- The policy checks are starter rules, not a complete legal, security, or privacy policy engine.
- The workflow does not persist audit events to PostgreSQL, create tickets, notify staff, or send customer messages. Those integrations require your credentials and environment.
- Human review is represented by a safe 202 webhook response. Connect an authenticated review queue or helpdesk workflow before production.
- The confidence score is model-supplied and is not a calibrated probability.
- This workflow is not a compliance certification and has not been tested against your live n8n instance.

## Portfolio evidence checklist

Only describe the system as operational after you have:
- Imported it into your n8n instance and configured credentials.
- Run all cases in `../test-data/workflow-smoke-tests.json`.
- Captured actual successful execution screenshots with secrets and personal data hidden.
- Saved execution results and documented any limitations.
- Confirmed the n8n version and node compatibility.

Suggested screenshots: full workflow canvas; classification node output; retrieval evidence; policy review route; citation/confidence gate; final webhook response; one human-review execution. Do not fabricate screenshots or show API keys.
