import base64
import os
from openai import OpenAI

client = OpenAI(
    api_key=os.environ["CERTAEDGE_API_KEY"],
    base_url=os.environ.get("CERTAEDGE_BASE_URL", "https://certaedge.com/v1"),
)

model = os.environ.get("CERTAEDGE_IMAGE_MODEL", "gpt-image-1.5")

result = client.images.generate(
    model=model,
    prompt="A clean isometric diagram of an API gateway connecting three model nodes",
    size="1024x1024",
)

item = result.data[0]
if getattr(item, "b64_json", None):
    with open("output.png", "wb") as f:
        f.write(base64.b64decode(item.b64_json))
    print("Saved output.png")
elif getattr(item, "url", None):
    print("Image URL:", item.url)
