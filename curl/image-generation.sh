#!/usr/bin/env bash
set -euo pipefail

: "${CERTAEDGE_API_KEY:?Set CERTAEDGE_API_KEY before running}"
MODEL="${CERTAEDGE_IMAGE_MODEL:-gpt-image-1.5}"

curl --fail-with-body --request POST 'https://certaedge.com/v1/images/generations' \
  --header "Authorization: Bearer ${CERTAEDGE_API_KEY}" \
  --header 'Content-Type: application/json' \
  --data "{
    \"model\": \"${MODEL}\",
    \"prompt\": \"A minimalist architectural lighthouse at sunset, warm studio lighting\",
    \"size\": \"1024x1024\",
    \"n\": 1
  }" > image-response.json

python3 -c 'import base64, json; d = json.load(open("image-response.json"))["data"][0]; open("output.png", "wb").write(base64.b64decode(d["b64_json"])) if d.get("b64_json") else print("Image URL:", d.get("url"))'
echo "Done. Check output.png or the printed URL, then verify charges in CertaEdge Usage Logs."
