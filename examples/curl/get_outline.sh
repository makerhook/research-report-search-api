#!/usr/bin/env bash
# Get a Report's Outline – cURL example
# Usage: MAKERHOOK_API_KEY=your-key bash get_outline.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/outline" \
  -H "Authorization: Bearer ${MAKERHOOK_API_KEY}"
