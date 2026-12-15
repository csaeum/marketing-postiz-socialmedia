# Google My Business / Google Business Profile in Postiz einrichten

Postiz nennt diese Integration `Google My Business`. Gemeint ist das Posten auf dein Google Business Profile.

## Voraussetzungen

- Verifiziertes Google Business Profile.
- Google-Konto mit Owner- oder Manager-Zugriff auf das Business Profile.
- Google Cloud Projekt.
- Freigabe fuer die Google My Business API. Google verlangt dafuer einen Access Request.

## Schritt 1: API-Zugriff bei Google beantragen

1. Oeffne die Google-Doku zum Zugriff: `https://developers.google.com/my-business/content/prereqs#request-access`.
2. Access Request fuer die Google My Business API absenden.
3. Auf Freigabe warten. Das kann einige Tage dauern.

Ohne Freigabe erscheint die `Google My Business API` oft nicht in der API Library.

## Schritt 2: Google Cloud Projekt erstellen

1. Oeffne `https://console.cloud.google.com/projectselector2/apis/credentials`.
2. Neues Projekt erstellen oder bestehendes Projekt auswaehlen.
3. Projekt fuer Postiz eindeutig benennen.

Du kannst dasselbe Google Cloud Projekt auch fuer YouTube verwenden.

## Schritt 3: APIs aktivieren

In `APIs & Services` -> `Library` diese APIs aktivieren:

- `Google My Business API`, erst nach Access-Approval sichtbar.
- `My Business Account Management API`.
- `My Business Business Information API`.

## Schritt 4: OAuth Consent Screen konfigurieren

1. `OAuth consent screen` oeffnen.
2. User Type `External` waehlen, ausser du nutzt eine passende Google Workspace Organisation.
3. App-Name, Support-E-Mail und Entwicklerkontakt eintragen.
4. Dich selbst als Test User hinzufuegen, falls die App noch im Testmodus bleibt.
5. Wizard speichern.

## Schritt 5: OAuth Client erstellen

1. `Credentials` oeffnen.
2. `Create Credentials` -> `OAuth client ID` waehlen.
3. Application Type `Web application` waehlen.
4. Namen vergeben, z. B. `Postiz Google My Business`.
5. Autorisierte Redirect URI eintragen:

```text
https://DEINE-POSTIZ-DOMAIN/integrations/social/gmb
```

Beispiel:

```text
https://postiz.example.com/integrations/social/gmb
```

6. OAuth Client erstellen.

## Schritt 6: Client ID und Secret eintragen

Nach dem Erstellen zeigt Google die OAuth-Zugangsdaten an.

In `.env` eintragen:

```env
GOOGLE_GMB_CLIENT_ID=DEINE_GOOGLE_CLIENT_ID
GOOGLE_GMB_CLIENT_SECRET=DEIN_GOOGLE_CLIENT_SECRET
```

## Schritt 7: Postiz neu starten

```bash
docker compose down
docker compose up -d
```

## Schritt 8: Google My Business Channel verbinden

1. Postiz oeffnen.
2. `Add Channel` anklicken.
3. `Google My Business` auswaehlen.
4. Mit dem Google-Konto autorisieren, das Zugriff auf dein Business Profile hat.
5. Gewuenschtes Business Profile auswaehlen.

## Fehlerquellen

- `Google My Business API` ist nicht freigegeben oder nicht aktiviert.
- OAuth Consent Screen hat dich nicht als Test User, solange die App im Testmodus ist.
- Der Google-Account hat keinen Owner-/Manager-Zugriff auf das Business Profile.
- Redirect-URI nutzt nicht `/integrations/social/gmb`.
- Analytics koennen leer bleiben, wenn das Profil neu, unverifiziert oder der Zeitraum ungeeignet ist.
