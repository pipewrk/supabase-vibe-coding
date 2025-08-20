Output demo/open-then-read.gif
Require jq

Set Shell "bash"
Set FontSize 18
Set Width 1000
Set Height 620
Set TypingSpeed 95 ms
Set CursorBlink false

# Prep (hidden): load env and define pretty printers
Hide
Type 'set -a; source .env; set +a'
Enter
Type 'clear'
Enter
Sleep 400 ms
Show

# INSERT (multiline, with subtle pauses)
Type 'curl -sS "$SUPABASE_URL/rest/v1/notes" \'
Enter
Sleep 180 ms
Type '  -H "apikey: $SUPABASE_PUBLISHABLE_KEY" \'
Enter
Sleep 130 ms
Type '  -H "Authorization: Bearer $SUPABASE_PUBLISHABLE_KEY" \'
Enter
Sleep 190 ms
Type '  -H "Content-Type: application/json" \'
Enter
Sleep 120 ms
Type '  -H "Prefer: return=representation" \'
Enter
Sleep 150 ms
Type '  -d "{\"content\":\"Open demo note\"}" | jq .'
Enter
Sleep 2400 ms

Type 'curl -sS "$SUPABASE_URL/rest/v1/notes?select=*"\'
Enter
Sleep 200 ms
Type '  -H "apikey: $SUPABASE_PUBLISHABLE_KEY" \'
Enter
Sleep 180 ms
Type '  -H "Authorization: Bearer $SUPABASE_PUBLISHABLE_KEY" | jq .'
Enter
Sleep 4200 ms