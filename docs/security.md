# Security and Privacy

This document defines controls to implement and test. It is not a security certification or regulatory compliance claim.

## Secrets
Store API keys in n8n credential storage or a secret manager. Never commit .env, tokens, webhook secrets, database passwords or private keys. Use least privilege and rotate suspected exposed credentials.

## Ingress
Use HTTPS; verify webhook signatures where supported; validate schema, size, tenant, timestamp and replay window; apply rate limiting; use idempotency keys.

## Personal data
Minimize collection; redact secrets and unnecessary PII before model calls and logs; define retention/deletion with the deploying organization; use synthetic public demo data.

## Retrieval security
Enforce tenant and document ACL filters before retrieval. Use approved sources and retain source version/hash. Treat retrieved text as untrusted. Validate citations against the evidence bundle.

## Agent permissions
Retrieval is read-only. Synthesis drafts only. No autonomous refunds, permission changes or irreversible account actions. High-impact operations require deterministic authorization and human approval.

## Storage and operations
Use encrypted transport and encrypted storage where supported. Separate dev/staging/prod. Restrict database roles and network access. Redact execution logs. Establish backup, retention, incident response and credential rotation procedures.

## Release security gate
Test cross-tenant isolation, access controls, secret leakage, retention, log redaction, prompt injection and recovery before production claims.
