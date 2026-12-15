# LinkedIn in Postiz einrichten

Postiz unterscheidet LinkedIn-Profil und LinkedIn Page. Beide verwenden dieselben Credentials, aber unterschiedliche Redirect-URIs.

## Voraussetzungen

- LinkedIn Developer Account.
- Fuer Unternehmensseiten brauchst du Admin-Zugriff auf die LinkedIn Page.
- Die LinkedIn-App muss verifiziert werden, wenn du erweiterte Produkte/Berechtigungen benoetigst.

## Schritt 1: LinkedIn-App erstellen

1. Oeffne `https://www.linkedin.com/developers/apps`.
2. `Create app` anklicken.
3. App-Name, LinkedIn Page, Logo und Datenschutz-URL ausfuellen.
4. App erstellen.

## Schritt 2: Produkte hinzufuegen

In der App unter `Products` die benoetigten Produkte hinzufuegen:

- `Share on LinkedIn`
- `Sign in with LinkedIn using OpenID Connect`
- `Advertising API`

Wichtig: Laut Postiz-Doku ist die `Advertising API` wichtig, damit Tokens aktualisiert werden koennen. Dafuer muss meist ein Request-Formular bei LinkedIn ausgefuellt werden.

## Schritt 3: Redirect-URIs eintragen

Unter `Auth` -> `OAuth 2.0 settings` die passenden Redirect-URIs eintragen.

Fuer persoenliches LinkedIn-Profil:

```text
https://DEINE-POSTIZ-DOMAIN/integrations/social/linkedin
```

Fuer LinkedIn-Unternehmensseite:

```text
https://DEINE-POSTIZ-DOMAIN/integrations/social/linkedin-page
```

Wenn du beide in Postiz nutzen willst, trage beide Redirect-URIs ein.

## Schritt 4: Client ID und Secret kopieren

Unter `Auth` kopieren:

- `Client ID` -> `LINKEDIN_CLIENT_ID`
- `Client Secret` -> `LINKEDIN_CLIENT_SECRET`

In `.env` eintragen:

```env
LINKEDIN_CLIENT_ID=DEINE_CLIENT_ID
LINKEDIN_CLIENT_SECRET=DEIN_CLIENT_SECRET
```

## Schritt 5: Postiz neu starten

```bash
docker compose down
docker compose up -d
```

## Schritt 6: LinkedIn Channel verbinden

1. Postiz oeffnen.
2. `Add Channel` anklicken.
3. Fuer Profil `LinkedIn` auswaehlen.
4. Fuer Unternehmensseite `LinkedIn Page` auswaehlen.
5. LinkedIn-Autorisierung abschliessen.

## Hinweise

- PDF-/Dokument-Carousels werden laut Postiz-Doku nur bei LinkedIn Page unterstuetzt.
- Fuer LinkedIn Pages muss dein LinkedIn-Account Admin der Page sein.

## Fehlerquellen

- Redirect-URI fuer `linkedin-page` fehlt, wenn du eine Unternehmensseite verbinden willst.
- `Advertising API` wurde nicht beantragt, Tokens koennen spaeter nicht sauber refreshed werden.
- App-Verifizierung ist unvollstaendig.
- Der autorisierende LinkedIn-User ist kein Page-Admin.
