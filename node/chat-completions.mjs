const apiKey = process.env.CERTAEDGE_API_KEY;
if (!apiKey) {
  throw new Error("Set CERTAEDGE_API_KEY before running");
}

const model = process.env.CERTAEDGE_CHAT_MODEL || "deepseek-v4-pro";

const res = await fetch("https://certaedge.com/v1/chat/completions", {
  method: "POST",
  headers: {
    Authorization: `Bearer ${apiKey}`,
    "Content-Type": "application/json",
  },
  body: JSON.stringify({
    model,
    messages: [{ role: "user", content: "Reply with the single word: connected" }],
  }),
});

if (!res.ok) {
  throw new Error(`HTTP ${res.status}: ${await res.text()}`);
}

const data = await res.json();
console.log("Model:", data.model);
console.log("Reply:", data.choices?.[0]?.message?.content);
console.log("Usage:", data.usage);
