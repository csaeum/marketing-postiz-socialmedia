# Facebook in Postiz einrichten

Facebook und Instagram koennen in Postiz dieselbe Meta-App verwenden. Fuer Facebook-Seiten wird `FACEBOOK_APP_ID` und `FACEBOOK_APP_SECRET` genutzt.

## Voraussetzungen

- Du hast Zugriff auf die Facebook-Seite, die du posten moechtest.
- Du hast Zugriff auf das passende Meta Business Portfolio.
- Fuer oeffentliche Nutzung brauchst du in der Regel Business-Verifizierung und App-Review.

## Schritt 1: Meta-App erstellen

1. Oeffne `https://developers.facebook.com/apps/creation/`.
2. Waehle dein Business Portfolio aus.
3. Erstelle eine neue App.
4. Als App-Typ `Other` waehlen.
5. Danach `Business` waehlen.
6. App-Namen, Kontakt-E-Mail und Business-Daten ausfuellen.
7. App erstellen.

## Schritt 2: Login for Business aktivieren

1. In der Meta-App zu `Add products` gehen.
2. `Facebook Login for Business` beziehungsweise `Login for Business` einrichten.
3. OAuth-Einstellungen oeffnen.

## Schritt 3: Redirect-URI eintragen

In Meta als gueltige OAuth Redirect URI eintragen:

```text
https://DEINE-POSTIZ-DOMAIN/integrations/social/facebook
```

Beispiel:

```text
https://postiz.example.com/integrations/social/facebook
```

## Schritt 4: Berechtigungen beantragen

Fuer Facebook-Seiten benoetigt Postiz typischerweise diese erweiterten Berechtigungen:

- `pages_show_list`
- `business_management`
- `pages_manage_posts`
- `pages_manage_engagement`
- `pages_read_engagement`
- `read_insights`

Wenn du die App nur selbst nutzt und dein Account als App-Rolle hinterlegt ist, kann Entwicklung/Testbetrieb ausreichen. Fuer echte sichtbare Posts fuer normale Nutzer muss die App auf `Live` stehen.

## Schritt 5: App ID und Secret kopieren

1. In der Meta-App zu `App settings` -> `Basic` gehen.
2. `App ID` kopieren.
3. `App Secret` anzeigen und kopieren.
4. In `.env` eintragen:

```env
FACEBOOK_APP_ID=DEINE_APP_ID
FACEBOOK_APP_SECRET=DEIN_APP_SECRET
```

## Schritt 6: Postiz neu starten

```bash
docker compose down
docker compose up -d
```

## Schritt 7: Facebook Channel verbinden

1. Postiz oeffnen.
2. `Add Channel` anklicken.
3. `Facebook` auswaehlen.
4. Bei Meta anmelden und die gewuenschte Seite freigeben.
5. In Postiz pruefen, ob die Facebook-Seite als Channel angezeigt wird.

## Fehlerquellen

- App ist noch im Development Mode: Posts oder Medien sind nur fuer App-Rollen sichtbar.
- Redirect-URI stimmt nicht exakt mit `FRONTEND_URL` plus `/integrations/social/facebook` ueberein.
- Der Facebook-User ist kein Admin/Manager der Seite.
- Erweiterte Berechtigungen wurden nicht freigegeben oder nicht per App-Review genehmigt.
