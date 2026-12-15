# Pinterest in Postiz einrichten

Pinterest benoetigt fuer Postiz einen Pinterest Company Account und eine App im Pinterest Developer Dashboard.

## Voraussetzungen

- Pinterest Business/Company Account.
- Zugriff auf `https://developers.pinterest.com/apps/`.
- Oeffentliche Postiz-HTTPS-Domain.

## Schritt 1: Pinterest-App erstellen

1. Oeffne `https://developers.pinterest.com/apps/`.
2. Neue App erstellen.
3. Alle Pflichtangaben ausfuellen.
4. App zur Pruefung/Approval einreichen, falls Pinterest das verlangt.

## Schritt 2: Redirect-URI eintragen

In der Pinterest-App als Redirect URI eintragen:

```text
https://DEINE-POSTIZ-DOMAIN/integrations/social/pinterest
```

Beispiel:

```text
https://postiz.example.com/integrations/social/pinterest
```

## Schritt 3: App ID und Secret kopieren

Im Pinterest Developer Dashboard kopieren:

- `App id` -> `PINTEREST_CLIENT_ID`
- `App secret key` -> `PINTEREST_CLIENT_SECRET`

In `.env` eintragen:

```env
PINTEREST_CLIENT_ID=DEINE_APP_ID
PINTEREST_CLIENT_SECRET=DEIN_APP_SECRET_KEY
```

## Schritt 4: Postiz neu starten

```bash
docker compose down
docker compose up -d
```

## Schritt 5: Pinterest Channel verbinden

1. Postiz oeffnen.
2. `Add Channel` anklicken.
3. `Pinterest` auswaehlen.
4. Pinterest-Autorisierung abschliessen.
5. Board/Konto in Postiz pruefen.

## Fehlerquellen

- Kein Pinterest Business/Company Account.
- App ist noch nicht approved.
- Redirect-URI wurde mit falscher Domain oder HTTP statt HTTPS eingetragen.
- `PINTEREST_CLIENT_ID` und `PINTEREST_CLIENT_SECRET` vertauscht.
