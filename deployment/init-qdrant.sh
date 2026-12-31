#!/usr/bin/env sh
set -eu
QDRANT_URL="${QDRANT_URL:-http://localhost:6333}"
curl --fail --silent --show-error -X PUT "$QDRANT_URL/collections/support_knowledge" -H 'Content-Type: application/json' -d '{"vectors":{"size":768,"distance":"Cosine"}}'
