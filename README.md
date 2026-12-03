# deployment
## Keycloak login theme

The theme is in `keycloak-chart/themes/viluchat` and is mounted into Keycloak from a ConfigMap. After `./install.sh`, enable it in the admin console:

1. Realm `chat` → Realm settings → Themes → Login theme: `viluchat`.
2. For "Keep me signed in", turn on Realm settings → Login → Remember me.

Run `./install.sh` again after changing the theme; the pod restarts by itself.
