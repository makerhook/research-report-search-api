#!/usr/bin/env bash
# Search in My Reports – cURL example
# Usage: MAKERHOOK_API_KEY=your-key bash search_my_reports.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.makerhook.com/v1/account/search" \
  -H "Authorization: Bearer ${MAKERHOOK_API_KEY}" \
  --data-urlencode 'query=online sales forecast' \
  --data-urlencode limit=5
