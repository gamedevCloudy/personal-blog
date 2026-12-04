# Markdown for Agents — deployment guide

Implements the Cloudflare "Markdown for Agents" protocol
(https://developers.cloudflare.com/fundamentals/reference/markdown-for-agents/)
self-hosted: `aayushdev.xyz` sits behind the Cloudflare proxy, but instead of
paying for Cloudflare's edge converter, the origin serves the page's original
Markdown directly when an agent asks for it.

**Protocol summary:**

| Agent sends                                  | Origin replies                          |
| -------------------------------------------- | --------------------------------------- |
| `GET /about/` + `Accept: text/markdown`      | `200`, `Content-Type: text/markdown; charset=utf-8`, body = Markdown with YAML frontmatter |
| `GET /about/` (normal browser Accept)        | `200`, HTML (unchanged)                 |

Both responses carry `Vary: accept` and the default Content Signals policy
`Content-Signal: ai-train=yes, search=yes, ai-input=yes`.

## How it works

1. **Build time (Hugo):** `hugo.toml` declares a `text/markdown` output format,
   so every page is emitted as `/<page>/index.md` alongside `/<page>/index.html`.
   Templates in `layouts/` produce the Cloudflare-compatible format
   (YAML frontmatter: `title`, `description`, `image`; then body Markdown).
2. **Request time (nginx on the VPS):** the two conf files in this directory
   negotiate on the `Accept` header for clean URLs and serve `.md` with the
   right MIME type and headers.
3. **Cloudflare proxy:** passes origin responses through untouched (the paid
   edge converter is *not* enabled), plus one Cache Rule so the edge never
   mixes up the HTML and Markdown variants (see below).

`deploy.sh` needs no changes — rsync already ships the new `.md` files.

## Origin setup (ALREADY APPLIED on the VPS — Dec 2026)

This was applied directly on the origin server (the VPS is the working
machine). Kept here for reference / rebuilding a fresh server:

1. Registered the MIME type in `/etc/nginx/mime.types` (line after `text/html`):
   ```nginx
   text/markdown                         md;
   ```
2. Copied the confs to `/etc/nginx/snippets/` as
   `markdown-agents-http.conf` and `markdown-agents-server.conf`.
3. Added `include snippets/markdown-agents-http.conf;` at the top of
   `/etc/nginx/sites-enabled/aayushdev.xyz` (http-context map), and
   `include snippets/markdown-agents-server.conf;` inside the main
   `server{}` block. A backup of the pre-change file is kept at
   `/etc/nginx/aayushdev.xyz.bak-markdown-agents`.
4. `nginx -t && systemctl reload nginx`.

Notes for the existing server block:

- The snippet adds two regex locations (`~ /$` and `~ \.md$`) which take
  precedence over prefix locations such as `location /` for matching URIs.
  Plain files (`/resume.pdf`, images, …) keep flowing through the existing
  prefix locations, since they don't end in `/` or `.md`.
- `add_header` directives at `server{}` level: if an existing `location`
  defines its *own* `add_header`, nginx inheritance rules mean the
  `Vary`/`Content-Signal` headers won't apply inside it — copy the two
  `add_header` lines into such locations if any exist.

## One-time Cloudflare setup (free plan, dashboard)

Cloudflare's edge cache keys on URL only and ignores `Vary: Accept`, so
without a rule the first variant fetched at a URL (HTML or Markdown) would be
cached for everyone. Fix with a Cache Rule:

Dashboard → your zone → **Rules → Cache Rules → Create rule**:

- Rule name: `Bypass cache for Markdown agents`
- Switch to **Edit expression** and use:
  ```
  http.request.headers["accept"][0] contains "text/markdown"
  ```
- Then set: **Cache eligibility → Bypass cache**
- Deploy.

Equivalent API call (needs an API token with Zone / Cache Rules edit):

```sh
curl -X PUT "https://api.cloudflare.com/client/v4/zones/<ZONE_ID>/rulesets/phases/http_request_cache_settings/entrypoint" \
  -H "Authorization: Bearer <API_TOKEN>" \
  -H "Content-Type: application/json" \
  --data '{
    "rules": [{
      "expression": "http.request.headers[\"accept\"][0] contains \"text/markdown\"",
      "action": "set_cache_settings",
      "action_parameters": { "cache": false },
      "description": "Bypass cache for Markdown agents"
    }]
  }'
```

(If no "Cache Everything" rule exists for the zone, HTML/Markdown responses
are not edge-cached by default anyway — this rule is the safety net.)

## Verify

```sh
# Through Cloudflare:
curl -sI https://aayushdev.xyz/about/ -H 'Accept: text/markdown' | head -6
curl -s  https://aayushdev.xyz/about/ -H 'Accept: text/markdown' | head -8
curl -sI https://aayushdev.xyz/about/ | head -6   # still HTML

# Direct to origin (bypasses Cloudflare):
curl -sI http://demonkingswarn.live/about/ -H 'Accept: text/markdown' -H 'Host: aayushdev.xyz'
```

Expected on the markdown request:
`Content-Type: text/markdown; charset=utf-8`, `Vary: accept`,
`Content-Signal: ai-train=yes, search=yes, ai-input=yes`, and a body starting
with a `---` YAML frontmatter block.
