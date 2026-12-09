import os
from openai import OpenAI

client = OpenAI(
    api_key=os.environ["CERTAEDGE_API_KEY"],
    base_url=os.environ.get("CERTAEDGE_BASE_URL", "https://certaedge.com/v1"),
)

model = os.environ.get("CERTAEDGE_CHAT_MODEL", "deepseek-v4-pro")

response = client.chat.completions.create(
    model=model,
    messages=[{"role": "user", "content": "Reply with the single word: connected"}],
)

print("Model:", response.model)
print("Reply:", response.choices[0].message.content)
if response.usage:
    print("Usage:", response.usage)
