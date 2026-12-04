{{/* Markdown-for-Agents variant of the home page. */ -}}
{{- $description := or .Description .Site.Params.description -}}
---
title: {{ or .Title .Site.Title | jsonify }}
description: {{ $description | jsonify }}
---
{{ .RenderShortcodes }}

## Posts

{{ range (where .Site.RegularPages "Section" "posts").ByDate.Reverse }}
- {{ .Date.Format "2006-01-02" }} [{{ .Title }}]({{ .Permalink }})
{{- end }}
