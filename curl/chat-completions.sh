#!/usr/bin/env bash
set -euo pipefail

: "${CERTAEDGE_API_KEY:?Set CERTAEDGE_API_KEY before running}"
MODEL="${CERTAEDGE_CHAT_MODEL:-deepseek-v4-pro}"

curl --fail-with-body --request POST 'https://certaedge.com/v1/chat/completions' \
  --header "Authorization: Bearer ${CERTAEDGE_API_KEY}" \
  --header 'Content-Type: application/json' \
  --data "{
    \"model\": \"${MODEL}\",
    \"messages\": [{\"role\": \"user\", \"content\": \"Reply with the single word: connected\"}]
  }"
echo
