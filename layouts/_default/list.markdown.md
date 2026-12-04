{{/* Markdown-for-Agents variant of section list pages (/posts/, /lists/). */ -}}
{{- $description := or .Description .Site.Params.description -}}
---
title: {{ or .Title .Site.Title | jsonify }}
description: {{ $description | jsonify }}
---
{{ .RenderShortcodes }}

{{ range .Pages }}
- {{ .Date.Format "2006-01-02" }} [{{ .Title }}]({{ .Permalink }})
{{- end }}
