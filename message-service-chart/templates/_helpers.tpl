{{/* Environment shared by the app container and the migration Job. */}}
{{- define "svc.env" -}}
- name: DB_PASSWORD
  valueFrom:
    secretKeyRef:
      name: {{ .Chart.Name }}-db-credentials
      key: POSTGRES_PASSWORD
# $(DB_PASSWORD) is expanded by Kubernetes and must be defined before this entry.
- name: SQLALCHEMY_DATABASE_URI
  value: "postgresql+psycopg://{{ .Values.postgres.user }}:$(DB_PASSWORD)@{{ .Chart.Name }}-db:5432/{{ .Values.postgres.database }}"
- name: DB_POOL_SIZE
  value: {{ .Values.dbPoolSize | quote }}
- name: DB_MAX_OVERFLOW
  value: {{ .Values.dbMaxOverflow | quote }}
- name: KEYCLOAK_ISSUER
  value: {{ .Values.keycloak.issuer | quote }}
- name: KEYCLOAK_JWKS_URL
  value: {{ .Values.keycloak.jwksUrl | quote }}
- name: KEYCLOAK_AUDIENCE
  value: {{ .Values.keycloak.audience | quote }}
{{- with .Values.cors.allowedOrigins }}
- name: CORS_ALLOWED_ORIGINS
  value: {{ join "," . | quote }}
{{- end }}
{{- end -}}

{{/* File storage settings, only for the app container (the migration Job does not need them). */}}
{{- define "svc.storageEnv" -}}
- name: STORAGE_ENDPOINT_PUBLIC
  value: {{ required "storage.endpointPublic is required when storage.enabled" .Values.storage.endpointPublic | quote }}
- name: STORAGE_ENDPOINT_INTERNAL
  value: {{ required "storage.endpointInternal is required when storage.enabled" .Values.storage.endpointInternal | quote }}
- name: STORAGE_BUCKET_ATTACHMENTS
  value: {{ .Values.storage.bucket | default "attachments" | quote }}
- name: STORAGE_ACCESS_KEY
  valueFrom:
    secretKeyRef:
      name: {{ .Values.storage.secretName }}
      key: RUSTFS_ACCESS_KEY
- name: STORAGE_SECRET_KEY
  valueFrom:
    secretKeyRef:
      name: {{ .Values.storage.secretName }}
      key: RUSTFS_SECRET_KEY
{{- end -}}

{{/* Only for the relay or consumer: the web app never connects to RabbitMQ. */}}
{{- define "svc.rabbitmqEnv" -}}
- name: RABBITMQ_PASSWORD
  valueFrom:
    secretKeyRef:
      name: {{ .Values.rabbitmq.secretName }}
      key: RABBITMQ_DEFAULT_PASS
# $(RABBITMQ_PASSWORD) is expanded by Kubernetes and must be defined before this entry.
- name: RABBITMQ_URL
  value: "amqp://{{ .Values.rabbitmq.user }}:$(RABBITMQ_PASSWORD)@{{ .Values.rabbitmq.host }}:5672/"
{{- end -}}
