# Installation Postiz Stack

Dieser Stack nutzt die offizielle Postiz-Compose-Datei als Upstream-Basis und legt
alle lokalen Anpassungen in `docker-compose.override.yml` ab.

## 1. Upstream-Dateien aktualisieren

Empfohlen ueber Script:

```bash
./scripts/update-postiz-compose.sh
```

Optional auf einen bestimmten Branch, Tag oder Commit pinnen:

```bash
POSTIZ_COMPOSE_REF=main ./scripts/update-postiz-compose.sh
```

Das Script aktualisiert:

- `docker-compose.yml`
- `dynamicconfig/development-sql.yaml`

Alternative ohne Script:

```bash
curl -fsSL https://raw.githubusercontent.com/gitroomhq/postiz-docker-compose/main/docker-compose.yaml -o docker-compose.yml
mkdir -p dynamicconfig
curl -fsSL https://raw.githubusercontent.com/gitroomhq/postiz-docker-compose/main/dynamicconfig/development-sql.yaml -o dynamicconfig/development-sql.yaml
```

## 2. Lokale Konfiguration setzen

In `.env` alle Platzhalter ersetzen:

- `POSTIZ_DOMAIN`
- `HOSTRULE`
- `MAIN_URL`
- `FRONTEND_URL`
- `NEXT_PUBLIC_BACKEND_URL`
- `JWT_SECRET`
- `POSTIZ_POSTGRES_PASSWORD`
- `TEMPORAL_POSTGRES_PASSWORD`

Secrets erzeugen. Diese Befehle erzeugen nur `A-Z`, `a-z` und `0-9`, damit keine problematischen
Zeichen in `.env`, URLs oder Compose-Interpolation landen:

```bash
LC_ALL=C tr -dc 'A-Za-z0-9' </dev/urandom | head -c 64; printf '\n'  # JWT_SECRET
LC_ALL=C tr -dc 'A-Za-z0-9' </dev/urandom | head -c 48; printf '\n'  # POSTIZ_POSTGRES_PASSWORD
LC_ALL=C tr -dc 'A-Za-z0-9' </dev/urandom | head -c 48; printf '\n'  # TEMPORAL_POSTGRES_PASSWORD
```

`DISABLE_REGISTRATION` fuer die Ersteinrichtung:

- Erststart: `DISABLE_REGISTRATION=false`, damit du deinen eigenen Account registrieren kannst.
- Nach erfolgreicher Registrierung: `DISABLE_REGISTRATION=true` setzen.
- Danach Stack neu erstellen:

```bash
docker compose down
docker compose up -d
```

## 3. Volumes vorbereiten

Die Daten liegen wie bei deinem `mein-SuluCMS`-Stack als Bind-Volumes unter `./volumes/...`.

```bash
mkdir -p volumes/postiz-postgres volumes/postiz-redis volumes/postiz-config volumes/postiz-uploads volumes/temporal-postgres volumes/temporal-elasticsearch
```

## 4. Traefik-Netz pruefen

Das externe Traefik-Netz muss existieren:

```bash
docker network create traefik_proxy_network
```

Falls es schon existiert, meldet Docker nur einen Fehler wegen doppeltem Namen. Das ist unkritisch.

## 5. Compose pruefen

```bash
docker compose config -q
```

Wichtig: Das Override entfernt die direkten Upstream-Host-Ports fuer Postiz, Temporal und Temporal UI.
Veroeffentlicht wird nur ueber Traefik.

## 6. Starten

```bash
docker compose up -d
```

Logs ansehen:

```bash
docker compose logs -f postiz
```

## 7. Updates

```bash
./scripts/update-postiz-compose.sh
docker compose config -q
docker compose pull
docker compose up -d
```

Wenn `docker compose config -q` nach einem Upstream-Update fehlschlaegt, hat Postiz vermutlich die
Compose-Struktur geaendert. Dann muss `docker-compose.override.yml` angepasst werden.
