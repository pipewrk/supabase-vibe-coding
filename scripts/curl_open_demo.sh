#!/usr/bin/env bash
set -euo pipefail

# Load .env if present (does nothing if missing)
if [ -f .env ]; then
  set -a
  source .env
  set +a
fi

: "${SUPABASE_URL:?Set SUPABASE_URL in env}"
: "${SUPABASE_PUBLISHABLE_KEY:?Set SUPABASE_PUBLISHABLE_KEY in env}"

BASE="$SUPABASE_URL/rest/v1/notes"
if command -v jq >/dev/null 2>&1; then JQ="jq ."; else JQ="cat"; fi

echo ">>> Using base URL: $BASE"

echo
echo ">>> Insert (no auth, anon key) expect success when OPEN / failure when SECURE"
curl -sS "$BASE" \
  -H "apikey: $SUPABASE_PUBLISHABLE_KEY" \
  -H "Authorization: Bearer $SUPABASE_PUBLISHABLE_KEY" \
  -H "Content-Type: application/json" \
  -H "Prefer: return=representation" \
  -d '{"content":"hello from curl open demo"}' | $JQ

echo
echo ">>> Read (no auth, anon key) expect rows when OPEN / [] when SECURE"
curl -sS "$BASE?select=%2A" \
  -H "apikey: $SUPABASE_PUBLISHABLE_KEY" \
  -H "Authorization: Bearer $SUPABASE_PUBLISHABLE_KEY" | $JQ
