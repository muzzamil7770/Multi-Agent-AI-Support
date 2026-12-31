# Tenant-scoped knowledge ingestion

Import `workflows/02-knowledge-ingestion.json` and configure a dedicated Header Auth credential restricted to trusted knowledge administrators.

Payload: `tenant_id`, `source_key`, `title`, `text`, `status=approved`, optional `version`. The workflow embeds with Ollama `nomic-embed-text` and upserts a Qdrant point carrying tenant and approval metadata. The main workflow filters tenant and approved status.

Create collection `support_knowledge` with 768-dimensional cosine vectors before ingestion. If the embedding model changes, recreate/reindex with its actual vector dimensions.

Example: `{"tenant_id":"tenant-demo","source_key":"password-reset-v1","title":"Password reset policy","text":"Customers can reset passwords from the sign-in page using verified email. Reset links expire after 30 minutes.","status":"approved","version":1}`

**Security:** the workflow trusts its authenticated admin credential to authorize the tenant ID in the payload. For multi-tenant production, map each credential/principal to an explicit tenant at a trusted gateway or separate workflow; never let untrusted callers choose tenant IDs. Add document approval, version retirement/deletion, malware scanning and ingestion audit before company data.
