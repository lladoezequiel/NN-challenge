{{- define "insurance-app.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "insurance-app.fullname" -}}
{{- if .Values.fullnameOverride -}}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- include "insurance-app.name" . -}}
{{- end -}}
{{- end -}}

{{- define "insurance-app.labels" -}}
app.kubernetes.io/name: {{ include "insurance-app.name" . }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version | replace "+" "_" }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/part-of: insurance-platform
{{- end -}}

{{- define "insurance-app.selectorLabels" -}}
app.kubernetes.io/name: {{ include "insurance-app.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}