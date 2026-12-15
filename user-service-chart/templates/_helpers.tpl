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

{{/* Only for the app and the relay: the service account that renames and deletes users in Keycloak. */}}
{{- define "svc.keycloakAdminEnv" -}}
{{- with .Values.keycloak.admin }}
- name: KEYCLOAK_BASE_URL
  value: {{ .baseUrl | quote }}
- name: KEYCLOAK_REALM
  value: {{ .realm | quote }}
- name: KEYCLOAK_ADMIN_CLIENT_ID
  value: {{ .clientId | quote }}
- name: KEYCLOAK_ADMIN_CLIENT_SECRET
  valueFrom:
    secretKeyRef:
      name: {{ .secretName | default (printf "%s-keycloak-admin" $.Chart.Name) }}
      key: KEYCLOAK_ADMIN_CLIENT_SECRET
{{- end }}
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
