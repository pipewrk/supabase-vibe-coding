// Example Edge Function: call OpenAI with a server-side secret
// Deploy: supabase functions deploy complete
// Set secret: supabase secrets set OPENAI_API_KEY=sk-...
import { serve } from "https://deno.land/std/http/server.ts";

const OPENAI_API_KEY = Deno.env.get("OPENAI_API_KEY");

serve(async (req) => {
  if (!OPENAI_API_KEY) {
    return new Response("Missing OPENAI_API_KEY", { status: 500 });
  }
  try {
    const { prompt } = await req.json();
    const r = await fetch("https://api.openai.com/v1/chat/completions", {
      method: "POST",
      headers: {
        Authorization: `Bearer ${OPENAI_API_KEY}`,
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        model: "gpt-4o-mini",
        messages: [{ role: "user", content: prompt ?? "Say hello" }],
      }),
    });
    const text = await r.text();
    return new Response(text, { status: r.status });
  } catch (e) {
    return new Response(String(e), { status: 500 });
  }
});
