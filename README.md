# CertaEdge Examples

[![Docs](https://img.shields.io/badge/Docs-docs.certaedge.com-blue)](https://docs.certaedge.com/en/)
[![Models & Pricing](https://img.shields.io/badge/Models-Public%20Catalog-brightgreen)](https://certaedge.com/api/model-catalog/)
[![llms.txt](https://img.shields.io/badge/AI%20Index-llms.txt-purple)](https://certaedge.com/llms.txt)

[中文说明 (README.zh_CN.md)](./README.zh_CN.md)

Runnable starter examples and client configuration templates for **[CertaEdge](https://certaedge.com/)** — a managed multi-model AI API gateway supporting OpenAI-compatible Chat Completions, Responses, Images Generations, Anthropic Messages, and Gemini Generate Content through a single Base URL and API key.

## Quick Base URL Reference

| Client / SDK | Base URL | Endpoint | Official Guide |
| --- | --- | --- | --- |
| OpenAI Python / Node SDK | `https://certaedge.com/v1` | `POST /v1/chat/completions`, `/v1/responses`, `/v1/images/generations` | [First Request](https://docs.certaedge.com/en/getting-started/first-request.html) |
| Claude Code / Anthropic SDK | `https://certaedge.com` | `POST /v1/messages` | [Claude Code Guide](https://docs.certaedge.com/en/tools/claude-code.html) |
| Codex CLI | `https://certaedge.com/v1` | `POST /v1/responses` | [Codex Guide](https://docs.certaedge.com/en/tools/codex.html) |
| CC Switch | `https://certaedge.com` (Claude Code) / `https://certaedge.com/v1` (Codex) | Matches selected app | [CC Switch Guide](https://docs.certaedge.com/en/tools/cc-switch.html) |
| Cursor / Cline / Roo | `https://certaedge.com/v1` | `POST /v1/chat/completions` | [Cursor Guide](https://docs.certaedge.com/en/tools/cursor.html) |
| Cherry Studio | `https://certaedge.com` | `POST /v1/chat/completions` | [Cherry Studio Guide](https://docs.certaedge.com/en/tools/cherry-studio.html) |
| Dify / n8n | `https://certaedge.com/v1` | OpenAI-compatible / HTTP | [Dify](https://docs.certaedge.com/en/tools/dify.html) · [n8n](https://docs.certaedge.com/en/tools/n8n.html) |

> **Avoiding `/v1/v1` 404 errors:** Clients that append `/v1/messages` themselves (such as Claude Code and the Anthropic SDK) must use `https://certaedge.com` without `/v1`. Clients that append `/chat/completions` or `/responses` (such as OpenAI SDKs, Codex CLI, and Cursor) should use `https://certaedge.com/v1`.

## Check Available Models Before Running

Always confirm live model availability and supported endpoints in the [Public Model Reference](https://certaedge.com/api/model-catalog/) (or compare workloads in the [Model Selection & Protocol Quick Reference](https://docs.certaedge.com/en/getting-started/model-selection.html)):

- **Multi-protocol coding & reasoning:** [`deepseek-v4-pro`](https://certaedge.com/api/model-catalog/model/deepseek-v4-pro)
- **Fast / low-cost chat & extraction:** [`deepseek-v4.1-flash`](https://certaedge.com/api/model-catalog/model/deepseek-v4.1-flash), [`gpt-5.6-luna`](https://certaedge.com/api/model-catalog/model/gpt-5.6-luna)
- **Code review & complex tasks:** [`gpt-6.1-sol`](https://certaedge.com/api/model-catalog/model/gpt-6.1-sol), [`gpt-5.6-terra`](https://certaedge.com/api/model-catalog/model/gpt-5.6-terra)
- **Image generation (`POST /v1/images/generations`):** [`gpt-image-1.5`](https://certaedge.com/api/model-catalog/model/gpt-image-1.5), [`gpt-image-2`](https://certaedge.com/api/model-catalog/model/gpt-image-2)

## Repository Structure

```text
certaedge-examples/
├── .env.example
├── curl/
│   ├── chat-completions.sh
│   ├── anthropic-messages.sh
│   └── image-generation.sh
├── python/
│   ├── requirements.txt
│   ├── chat_completions.py
│   └── image_generation.py
├── node/
│   └── chat-completions.mjs
└── configs/
    ├── claude-code-settings.json
    └── codex-config.toml
```

## Setup

```bash
cp .env.example .env
export CERTAEDGE_API_KEY="sk-YOUR_API_KEY"
```

### Run curl examples

```bash
bash curl/chat-completions.sh
bash curl/anthropic-messages.sh
bash curl/image-generation.sh
```

### Run Python examples

```bash
pip install -r python/requirements.txt
python3 python/chat_completions.py
python3 python/image_generation.py
```

### Run Node.js example (Node 18+, zero dependencies)

```bash
node node/chat-completions.mjs
```

## Verify Usage and Billing

After sending a test request, open CertaEdge **Usage Logs** and match the timestamp and model ID to confirm token counts and USD charges. CertaEdge does not retain request bodies or use them for AI model training.

## Links

- Website: https://certaedge.com/
- Documentation (EN): https://docs.certaedge.com/en/
- 文档中心 (ZH): https://docs.certaedge.com/
- Public Model Catalog: https://certaedge.com/api/model-catalog/
- Full AI Reference (`llms-full.txt`): https://certaedge.com/llms-full.txt
