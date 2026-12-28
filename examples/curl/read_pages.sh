#!/usr/bin/env bash
# Read a Range of Pages – cURL example
# Usage: MAKERHOOK_API_KEY=your-key bash read_pages.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/pages" \
  -H "Authorization: Bearer ${MAKERHOOK_API_KEY}" \
  --data-urlencode from_page=10 \
  --data-urlencode to_page=12
