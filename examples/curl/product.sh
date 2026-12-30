#!/usr/bin/env bash
# Cybertek Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/cybertek/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.cybertek.fr/pny-rtx-5080-16gb-argb-overclocked-triple-fan-150243
