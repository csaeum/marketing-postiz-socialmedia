<!-- Projekt.md - Postiz - START -->
# Docker Stack: Postiz (Social-Media-Planung)

Docker-Compose-Stack für Postiz hinter dem zentralen Traefik. Die Upstream-Datei von
`gitroomhq/postiz-docker-compose` bleibt unverändert, alle eigenen Anpassungen stehen im Override.

- **postiz**: App (Traefik-Einstieg, TLS macht das zentrale Traefik)
- **postiz-postgres**, **postiz-redis**: Datenbank und Cache der App
- **temporal** (mit Elasticsearch, Postgres, admin-tools, UI): Workflow-Engine für Hintergrundabläufe
- **spotlight**: Debug-Werkzeug aus dem Upstream (ohne Host-Port)

## Aufbau

- `docker-compose.yml` und `dynamicconfig/development-sql.yaml`: Upstream-Kopien, werden mit
  `scripts/update-postiz-compose.sh` aktualisiert. Nicht von Hand ändern.
- `docker-compose.override.yml`: Traefik-Labels, Env-Werte aus `.env`, entfernte Host-Ports, Volumes unter `./volumes/`.
- `.env`: Template mit Platzhaltern (`example.com`, leere Provider-Keys).

## Regeln

- Änderungen am Verhalten gehören in den Override, nicht in die Upstream-Datei, sonst gehen sie beim nächsten Update verloren.
- Echte Zugangsdaten und Provider-Keys nur auf dem Server (`.env.local`), nie ins Git.
- Die Daten unter `./volumes/` (Postgres, Redis, Uploads, Temporal) mitsichern.
<!-- Projekt.md - Postiz - ENDE -->
