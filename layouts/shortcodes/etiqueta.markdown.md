{{- $nombre := .Get 0 -}}
{{- $termino := site.GetPage (printf "tags/%s" ($nombre | lower | replaceRE "\\s+" "-")) -}}
{{- with $termino -}}
**{{ $.Get 1 | default (printf "Publicaciones sobre %s" $nombre) }}:**

{{- $f := where (where .Pages.ByDate.Reverse "RelPermalink" "ne" $.Page.RelPermalink) "Section" "ne" "clases" -}}
{{- $f = complement (where $f "Params.tags" "intersect" (slice "cursos" "Cursos")) $f -}}
{{ range $f | first 5 -}}
{{- $url := .Permalink -}}
{{- with .OutputFormats.Get "markdown" }}{{ $url = .Permalink }}{{ end -}}
- [{{ .Title | markdownify | plainify | htmlUnescape }}]({{ $url }})
{{ end -}}
{{- end -}}
