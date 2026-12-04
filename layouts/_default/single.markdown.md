{{/* Markdown-for-Agents variant of regular pages (Cloudflare-compatible
     output format: YAML frontmatter, body markdown. JSON-LD is omitted
     because the site's HTML does not emit JSON-LD.) */ -}}
{{- $description := or .Description (.Summary | plainify | htmlUnescape | replaceRE `\s+` ` ` | replaceRE `^\s+|\s+$` `` | truncate 280) -}}
---
title: {{ or .Title .Site.Title | jsonify }}
description: {{ $description | jsonify }}
{{- with .Params.featured_image }}
image: {{ . | absURL | jsonify }}
{{- end }}
---
{{ .RenderShortcodes }}
