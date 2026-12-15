# deployment

Argo CD deploys everything from `main`: `argocd/root.yaml` creates one Application per file in `argocd/apps/`,
with values from `environments/prod/` and Sealed Secrets from `secrets/prod/`. **Pushing to `main` deploys.**
The service repositories' CI pushes the new image tag to `environments/prod/` itself.

## Shared values

`environments/prod/shared.yaml` holds values that several charts must agree on. `filesUrl`, the public address of
file storage, is used by the RustFS ingress, by the Message Service to sign upload and download links, and by the
frontend's Content Security Policy. Change it there only. When installing a chart by hand, set `filesUrl` in its
`values.yaml`.

## RabbitMQ and the event pipeline

`rabbitmq-chart` is a single node with a persistent volume: no redundancy. The User Service chart adds the relay
(publishes `user.deleted`, `relation.requested` and `relation.accepted`), and the Message Service chart adds the
relay (publishes `message.created` and the other conversation events) and the consumer, all from the service's own image.

- **Password:** sealed in `secrets/prod/rabbitmq-credentials.yaml`. RabbitMQ reads it only when its volume is
  empty, so a new password also needs `rabbitmqctl change_password` in the pod.
- **Management UI** (not exposed): `kubectl -n vilu-chat port-forward rabbitmq-0 15672`, then
  <http://localhost:15672>, user `vilu_chat`. The password:
  `kubectl -n vilu-chat get secret rabbitmq-credentials -o jsonpath='{.data.RABBITMQ_DEFAULT_PASS}' | base64 -d`
- **Dead letters** (events the consumer could not apply):
  `kubectl -n vilu-chat exec rabbitmq-0 -- rabbitmqctl list_queues name messages`
- **Once, after the first deployment:** publish accounts that were deleted before the User Service wrote events:
  `kubectl -n vilu-chat exec deploy/user-service -- python -m app.events.backfill`

## Redis

`redis-chart` is one pod for the gateway's presence and the notification service's acks (see `notifications-spec.md`
in the main repository). Everything in it is ephemeral and has a TTL, so it has no volume, no persistence and no
password; it is only reachable inside the namespace. A restart makes every user look offline until their next heartbeat,
and the notification service then sends pushes instead, which is the intended fallback. Service name `redis`, port 6379
(`REDIS_URL=redis://redis:6379/0`). There are no secrets in the chart and no `values.yaml` is needed.

## Keycloak login theme

The theme is in `keycloak-chart/themes/viluchat` and is mounted into Keycloak from a ConfigMap. After `./install.sh`, enable it in the admin console:

1. Realm `chat` → Realm settings → Themes → Login theme: `viluchat`.
2. For "Keep me signed in", turn on Realm settings → Login → Remember me.

Run `./install.sh` again after changing the theme; the pod restarts by itself.
