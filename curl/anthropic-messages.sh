#!/usr/bin/env bash
set -euo pipefail

: "${CERTAEDGE_API_KEY:?Set CERTAEDGE_API_KEY before running}"
MODEL="${CERTAEDGE_ANTHROPIC_MODEL:-deepseek-v4-pro}"

curl --fail-with-body --request POST 'https://certaedge.com/v1/messages' \
  --header "x-api-key: ${CERTAEDGE_API_KEY}" \
  --header 'anthropic-version: 2023-06-01' \
  --header 'Content-Type: application/json' \
  --data "{
    \"model\": \"${MODEL}\",
    \"max_tokens\": 128,
    \"messages\": [{\"role\": \"user\", \"content\": \"Reply with the single word: connected\"}]
  }"
echo
