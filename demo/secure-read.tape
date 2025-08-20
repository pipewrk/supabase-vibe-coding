Output demo/secure-read.gif

Set Shell "bash"
Set FontSize 18
Set Width 1000
Set Height 620
Set TypingSpeed 60 ms
Set CursorBlink false

# Prep (hidden): env + helper function
Hide
Type 'set -euo pipefail'
Enter
Type 'set -a; source .env; set +a'
Enter
Type 'BASE="$SUPABASE_URL/rest/v1/notes"'
Enter
Type 'JQ=${JQ:-jq}; command -v "$JQ" >/dev/null 2>&1 || JQ=cat'
Enter
Type 'req_json() {'
Enter
Type '  local url="$1"; shift'
Enter
Type '  local tmp="$(mktemp)"'
Enter
Type '  local code'
Enter
Type '  code=$(curl -sS "$url" "$@" -o "$tmp" -w "%{http_code}")'
Enter
Type '  printf "\033[90mHTTP %s\033[0m\n" "$code"'
Enter
Type '  "$JQ" < "$tmp" || cat "$tmp"'
Enter
Type '  rm -f "$tmp"'
Enter
Type '}'
Enter
Type 'clear'
Enter
Show
Sleep 350 ms

Type 'req_json "$BASE?select=*" \'
Enter
Type '  -H "apikey: $SUPABASE_PUBLISHABLE_KEY" \' 
Enter
Type '  -H "Authorization: Bearer $SUPABASE_PUBLISHABLE_KEY"'
Enter
Sleep 2000 ms

Enter
Type 'req_json "$BASE" -X POST \'
Enter
Type '  -H "apikey: $SUPABASE_PUBLISHABLE_KEY" \' 
Enter
Type '  -H "Authorization: Bearer $SUPABASE_PUBLISHABLE_KEY" \'
Enter
Type '  -H "Content-Type: application/json" \'
Enter
Type '  -d "{\"content\":\"should fail under RLS\"}"'
Enter
Sleep 4200 ms
