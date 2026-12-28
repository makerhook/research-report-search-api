#!/usr/bin/env bash
# Read a Section – cURL example
# Usage: MAKERHOOK_API_KEY=your-key bash read_section.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/sections/3.6" \
  -H "Authorization: Bearer ${MAKERHOOK_API_KEY}"
