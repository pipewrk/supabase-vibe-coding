# Edge Function: complete
Demonstrates using a server-side secret. Never expose service/secret keys to the client.

## Deploy
supabase secrets set OPENAI_API_KEY=sk-...
supabase functions deploy complete

## Invoke (example)
curl -i --location \
  --header "Authorization: Bearer $(supabase functions secrets get ANON_KEY 2>/dev/null || echo YOUR_ANON_KEY)" \
  --header "Content-Type: application/json" \
  --data '{"prompt":"Write a haiku about RLS"}' \
  "$(supabase functions url complete 2>/dev/null || echo https://YOUR-PROJECT-FUNC-URL/complete)"
