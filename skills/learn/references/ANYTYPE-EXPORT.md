# Anytype Export

Optional mirror of every cheatsheet into the user's local Anytype vault. The vault is the consultation layer — the .md files in `$LEARNING_HOME` remain the source of truth. The export is a decision ladder, not a silent all-or-nothing:

1. `$LEARNING_HOME/anytype.json` missing → silent skip (integration not adopted).
2. Anytype desktop closed (local API not answering) → **ask the user to open Anytype**; if they decline, one line and skip.
3. API up → export. Prefer `mcp__anytype__*` tools when the MCP server is connected; otherwise use the direct HTTP fallback — the export does not depend on MCP.

## Config: `$LEARNING_HOME/anytype.json`

```json
{
  "space_id": "<id do space de destino>",
  "space_name": "Brain",
  "type_key": "cheatsheet",
  "template_id": null,
  "properties": {}
}
```

- `space_id`, `type_key` and `template_id` are vault preferences (non-secret) — they travel with the learning home. `properties` is optional extra metadata (`PropertyLinkWithValue` items) for every export.
- **Template:** the v1 API cannot mint a template (the template→type relation is hidden), so a real Anytype template is created in the UI (type → ⋯ → New template) and its id goes into `template_id`. Leave `null` until then — every export sends the full structured markdown anyway, so objects are born with the skeleton filled.
- The API key (secret) lives **only** in the MCP server config of each machine — in this machine's ZCode desktop, `~/.zcode/cli/setting.json` → `mcp.servers.anytype.env` → `OPENAPI_MCP_HEADERS` (a JSON string with `Authorization` and `Anytype-Version` headers). The same headers serve the HTTP fallback; nothing else holds the key.

## Direct HTTP fallback (no MCP needed)

Local API of the desktop app: `http://127.0.0.1:31009` (default; see "Repointing" below). Every request carries the two headers from `OPENAPI_MCP_HEADERS`. All request/response fields are **snake_case**.

- **Probe (is the app up?):** `GET /v1/spaces` → 200 with `data[]`. A 404 on `/` is normal — it does not mean the API is down.
- **Find duplicates:** `GET /v1/spaces/{space_id}/objects` → match by `name`; an existing object is PATCHed, never duplicated.
- **Create:** `POST /v1/spaces/{space_id}/objects` with `{"name": <title>, "body": <markdown>, "type_key": <from config>}` → 201. Field is `type_key` — `typeKey`/`objectType` are rejected with `400 TypeKey required`.
- **Update:** `PATCH /v1/spaces/{space_id}/objects/{object_id}` with `{"body": <markdown>}`.
- **Read-back quirk:** `GET` on the object returns the content in the `markdown` field; `body` comes back **empty**. That is the API's shape, not lost data — don't re-create or re-patch because of it.

MCP path, when available, wraps the same endpoints (`API-create-object`, `API-search-space`, …) with the same semantics.

## Known failure modes

- **`mcp__anytype__*` tools never appear across sessions:** MCP connects only at session start, and the ZCode desktop runtime builds its server list from `~/.zcode/cli/setting.json` → `mcp.servers` (+ plugins/injected) — an entry sitting only in `~/.zcode/cli/config.json` is silently ignored. Fixing that file is the user's restart away; meanwhile the HTTP fallback works regardless.
- **Connection refused on 31009:** Anytype desktop is closed — ask the user to open it (the app being open before a session starts is a *precondition*, never a problem).
- **401:** key revoked (Anytype → Settings → API Keys) — one line to the user, skip.

## Rules

- **Search before create.** Same-name object in the target space is updated, never duplicated.
- **Markdown, never blocks.** The server parses markdown into blocks; sending raw `blocks` is a different, unnecessary path.
- **One failure, one line, skip.** A broken export never breaks a session.
- **Close states it.** The session ending mentions the export outcome (created/updated/skipped, via MCP or HTTP) next to the cheatsheet path.
- **No keys in the skill.** Endpoint default `127.0.0.1:31009` lives here as documentation; the effective endpoint/key travel in the MCP config (`OPENAPI_MCP_HEADERS`) — repointing happens there, never in the skill.

## Repointing (future NAS)

Moving the vault to a headless anytype-cli on the NAS (port 31012, via ZeroTier) is a config change in the MCP server entry alone — base URL and key — plus updating the HTTP fallback base URL at call time. Nothing in the skill or learning home changes.

## For the human

- API key: Anytype → Settings → API Keys → Create New (or `npx -y @anyproto/anytype-mcp get-key`). It grants **write access to the vault** — one key per machine, revocable in the same screen.
- The Local API needs the desktop app open; it listens on `127.0.0.1:31009` and nothing leaves the machine.
- Reading trail: [Local API](https://doc.anytype.io/anytype/features/integrations/local-api.md) → [anytype-mcp README](https://github.com/anyproto/anytype-mcp) → [API v2 agent skill](https://developers.anytype.io/skill.md) → [OpenAPI v2 spec](https://developers.anytype.io/openapi-v2.yaml).
