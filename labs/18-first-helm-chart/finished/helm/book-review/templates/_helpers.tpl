{{/*
Expand the name of the chart.
*/}}
{{- define "book-review.name" -}}
{{- .Chart.Name }}
{{- end }}

{{/*
Create a default fully qualified app name using release name + chart name.
*/}}
{{- define "book-review.fullname" -}}
{{- printf "%s-%s" .Release.Name .Chart.Name | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels applied to all resources.
*/}}
{{- define "book-review.labels" -}}
app.kubernetes.io/name: {{ include "book-review.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels — used in matchLabels and pod template labels.
*/}}
{{- define "book-review.selectorLabels" -}}
app.kubernetes.io/name: {{ include "book-review.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}
