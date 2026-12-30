# Changelog

## 0.16.91-ha1

- Add Home Assistant UI translations (`translations/en.yaml`).

## 0.16.91-ha

- Sync with upstream FreeLLMAPI v0.16.91 (from v0.16.77)

## 0.16.77-ha

- Sync with upstream FreeLLMAPI v0.16.77 (from v0.16.72)
- Upstream: 60db Free workspace support for Vyas chat, WAV speech, Garuda transcription, and Judge decisions, plus Gemini Decision 2 support

## 0.16.72-ha1

- Fix: Switch `Dockerfile` package installation from `apt-get` to `apk add --no-cache` to match upstream `v0.16.72` migrating to an Alpine Linux base image

## 0.16.72-ha

- Sync with upstream FreeLLMAPI v0.16.72 (from v0.16.65)
- Upstream: New Cloudinary image generation and Nyckel sentiment classification providers, plus credential setup docs and fixes

## 0.16.65-ha

- Sync with upstream FreeLLMAPI v0.16.65 (from v0.16.62)
- New: Qwen4 35B A3B text chat on the native Puter adapter (pinned to the tested Infron route) and AI Horde support (v0.16.65)
- New: 768-dimensional Nomic text embeddings on Apify Free accounts and native Puter support for Qwen3.8 Max 0902 and Kimi K3.1 Pro Highspeed (v0.16.63)
- New: Image editing support on `POST /v1/images/generations` for Cloudflare FLUX.2 and AI Horde, plus `response_format` (`url` / `b64_json`) fix (v0.16.64)
- Fixes: Startup resilience for keyless custom providers, `/v1/providers` status alignment with `/v1/models`, Puter stream timeout handling, invalid-key/403 failover routing, Ollama `/api/generate` `options.stop` & image forwarding, and idle log cleanup
- Security: Media response size limits, `IMAGE_NORMALIZE_MAX_PIXELS` decode limit (default 64 MP), and SSRF protection blocking loopback/private image URLs

## 0.16.62-ha

- Sync with upstream FreeLLMAPI v0.16.62 (from v0.16.49)
- Parallel tool call fix for streamed chunks on `/v1/responses`, `/v1/messages`, Gemini, and Ollama endpoints
- Context compression fixes for repeated file reads and partial reads
- Clearer paused-key status and countdown when keys hit provider free limits, plus safer streaming keep-alive
- New Playground reasoning effort/thinking budget controls, `/v1` bare base URL chat routing, and expanded provider/model routes (Puter, BlazeAPI, Apify, Roboflow CLIP)

## 0.16.49-ha

- Sync with upstream FreeLLMAPI v0.16.49 (from v0.16.37)
- Upstream routing: New round-robin key selection strategy for load balancing across provider keys
- Upstream UI & CLI: Copy API URL button on Keys page; CLI supports reading provider key from stdin or environment variable
- Upstream error handling: Clearer 429 errors reporting exact block causes (cooldown, provider limit, quota); automatic failover on HTTP 405
- Upstream tool calls & Claude Code: Improved detection and formatting for tool calls in streamed `/v1/messages` requests; `--context-window` flag support
- Upstream providers & models: Pinned Puter chat routes (including Qwen4 Max, Qwen3.7 Flash) and dedicated provider updates

## 0.16.37.0

- Sync with upstream FreeLLMAPI v0.16.37 (from v0.16.31)
- Upstream additions: cheapllm.shop provider added with free OpenAI-compatible DeepSeek V4.1 Flash 1017 model (supports tools, JSON schema, and image input)
- Upstream fixes: Providers returning HTTP 200 with an error payload now trigger immediate failover with proper cooldown instead of being treated as empty answers
- Upstream stability updates and provider catalog sync

## 0.16.31.0

- Sync with upstream FreeLLMAPI v0.16.31 (from v0.16.19)
- Upstream additions: FreeInference DeepSeek V4 Flash chat/streaming, FreeModel BYOK chat, FreeTTS local personal BYOK speech, Groq Orpheus TTS, Rime speech
- New catalog adapters & search providers: Outcrawl web search, Zro by MoonMath.ai, PowerTokens provider, November renewable-free catalog additions
- Stability improvements for media routes, response-model validation, and streaming proxy reliability

## 0.16.19.0

- Sync with upstream FreeLLMAPI v0.16.19 (from v0.16.8)
- Adoption of standardized `<upstream_version>.<addon_revision>` versioning scheme
- Audio and video provider catalog expansion
- New provider support including nabh.cloud and JamAI
- Maintenance, streaming stability, and upstream proxy fixes
- No breaking changes or database migrations required

## 0.16.8

- Sync with upstream FreeLLMAPI v0.16.8 (from v0.15.0)
- Upstream Docker base: Node.js 20 to Node.js 24 (Node 20 EOL)
- New providers: IteraCompute (Qwen3.8-27b), Keenable keyless search, Brave Search
- New: Host-header allowlist (ALLOWED_HOSTS) for DNS rebinding protection (opt-in, off by default)
- New: Per-key proxy support, soft budget alerts, keep-alive pings for long-thinking models
- Fix: Long-reasoning stream early commit prevents client timeouts
- No breaking changes or database migrations required

## 0.15.0

- Initial release of the FreeLLMAPI Home Assistant OS add-on.
- Wrapped official multi-architecture container `ghcr.io/tashfeenahmed/freellmapi:v0.15.0` (`amd64`, `aarch64`).
- Direct port `3001` access for Web UI, OpenAI/Anthropic/Gemini APIs, and `/mcp`.
- Persistent storage mounted under `/data` (SQLite database, backups, encryption key).
- Automatic AES-256 encryption key generation and persistence in `/data/.encryption_key`.
- Configurable options: `encryption_key`, `proxy_url`, `declarative_config`, and `retention_days`.
- Stubs included for standalone / local Docker testing.
