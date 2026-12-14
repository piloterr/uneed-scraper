#!/usr/bin/env bash
# Uneed Alternatives API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./alternatives.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/uneed/alternatives" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.uneed.best/alternatives/product-hunt
