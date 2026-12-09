# CertaEdge 接入示例与配置模板

[English README](./README.md) · [中文文档](https://docs.certaedge.com/) · [公开模型目录与费率](https://certaedge.com/api/model-catalog/)

本仓库提供 **[CertaEdge](https://certaedge.com/)** 多模型 AI API 网关的可运行最小示例与常用客户端配置模板，覆盖 OpenAI Chat Completions、Responses、Images Generations、Anthropic Messages 与 Gemini 兼容端点。

## 常用客户端 Base URL 速查

| 客户端 / SDK | 推荐 Base URL | 对应端点 | 中文教程 |
| --- | --- | --- | --- |
| OpenAI Python / Node SDK | `https://certaedge.com/v1` | `/v1/chat/completions`、`/v1/responses`、`/v1/images/generations` | [首次调用](https://docs.certaedge.com/getting-started/first-request.html) |
| Claude Code | `https://certaedge.com` | `/v1/messages` | [Claude Code 教程](https://docs.certaedge.com/tools/claude-code.html) |
| Codex CLI | `https://certaedge.com/v1` | `/v1/responses` | [Codex 教程](https://docs.certaedge.com/tools/codex.html) |
| CC Switch | Claude Code 填 `https://certaedge.com`；Codex 填 `https://certaedge.com/v1` | 按应用自动匹配 | [CC Switch 教程](https://docs.certaedge.com/tools/cc-switch.html) |
| Cursor / Cline / Roo | `https://certaedge.com/v1` | `/v1/chat/completions` | [Cursor 教程](https://docs.certaedge.com/tools/cursor.html) |
| Cherry Studio | `https://certaedge.com` | `/v1/chat/completions` | [Cherry Studio 教程](https://docs.certaedge.com/tools/cherry-studio.html) |

## 快速运行

```bash
export CERTAEDGE_API_KEY="sk-YOUR_API_KEY"

# 1. Chat Completions (curl)
bash curl/chat-completions.sh

# 2. Anthropic Messages (curl)
bash curl/anthropic-messages.sh

# 3. 图片生成 gpt-image-1.5 (curl / Python)
bash curl/image-generation.sh
python3 python/image_generation.py

# 4. Node.js 零依赖调用
node node/chat-completions.mjs
```

调用前请先在[公开模型目录](https://certaedge.com/api/model-catalog/)或[模型选型与协议速查](https://docs.certaedge.com/getting-started/model-selection.html)确认目标模型处于**可用（Available）**状态。调用后可在控制台 **使用日志** 核对模型 ID、Token 消耗与实际费用。
