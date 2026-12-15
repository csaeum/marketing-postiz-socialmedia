# Instagram in Postiz einrichten

Postiz unterstuetzt zwei Instagram-Wege:

- Instagram ueber Facebook Business: empfohlen, wenn dein Instagram Professional Account mit einer Facebook-Seite verbunden ist.
- Instagram Standalone: direkte Instagram-Verbindung ohne Facebook-Seite, benoetigt aber einen professionellen Instagram-Account.

## Variante A: Instagram ueber Facebook Business

Diese Variante nutzt dieselbe Meta-App und dieselben `.env`-Variablen wie Facebook.

### Voraussetzungen

- Instagram-Konto ist ein Professional Account, also Business oder Creator.
- Instagram-Konto ist mit einer Facebook-Seite verbunden.
- Du hast Admin-/Manager-Zugriff auf Seite und Business Portfolio.

### Schritt 1: Meta-App erstellen oder vorhandene Facebook-App nutzen

Wenn du Facebook bereits eingerichtet hast, verwende dieselbe Meta-App. Sonst folge den Schritten aus [Facebook](facebook.md) bis zur Erstellung der Meta-App.

### Schritt 2: Login for Business konfigurieren

1. In der Meta-App `Facebook Login for Business` beziehungsweise `Login for Business` einrichten.
2. OAuth-Einstellungen oeffnen.

### Schritt 3: Redirect-URI eintragen

```text
https://DEINE-POSTIZ-DOMAIN/integrations/social/instagram
```

### Schritt 4: Instagram-Berechtigungen beantragen

Fuer Instagram ueber Facebook Business benoetigt Postiz typischerweise:

- `instagram_basic`
- `pages_show_list`
- `pages_read_engagement`
- `business_management`
- `instagram_content_publish`
- `instagram_manage_comments`
- `instagram_manage_insights`

### Schritt 5: App ID und Secret eintragen

```env
FACEBOOK_APP_ID=DEINE_META_APP_ID
FACEBOOK_APP_SECRET=DEIN_META_APP_SECRET
```

### Schritt 6: Postiz neu starten und verbinden

```bash
docker compose down
docker compose up -d
```

Danach in Postiz `Add Channel` -> `Instagram` auswaehlen und den Meta-Flow autorisieren.

## Variante B: Instagram Standalone

Diese Variante nutzt eigene Instagram-App-Credentials.

### Voraussetzungen

- Instagram-Konto ist ein Professional Account.
- Du hast Zugriff auf Meta for Developers.

### Schritt 1: Instagram-Produkt in Meta einrichten

1. Oeffne deine Meta-App oder erstelle eine neue App unter `https://developers.facebook.com/apps/creation/`.
2. Fuege das Produkt `Instagram` hinzu.
3. `Instagram Business Login` einrichten.

### Schritt 2: Redirect-URI eintragen

```text
https://DEINE-POSTIZ-DOMAIN/integrations/social/instagram-standalone
```

### Schritt 3: Instagram App ID und Secret kopieren

Im Instagram-Produkt die `Instagram App ID` und das `Instagram App Secret` kopieren.

In `.env` eintragen:

```env
INSTAGRAM_APP_ID=DEINE_INSTAGRAM_APP_ID
INSTAGRAM_APP_SECRET=DEIN_INSTAGRAM_APP_SECRET
```

### Schritt 4: App-Rollen setzen, falls noetig

Wenn die App noch nicht live/freigegeben ist:

1. In Meta zu `App Roles` gehen.
2. Den Instagram-Account als `Instagram Tester` hinzufuegen.
3. Im Instagram-Konto die Tester-Einladung unter `Apps and Websites` akzeptieren.

### Schritt 5: Postiz neu starten und verbinden

```bash
docker compose down
docker compose up -d
```

Danach in Postiz `Add Channel` -> `Instagram (Standalone)` auswaehlen.

## Hinweise

- Reels mit Audio/Music sind laut Postiz-Doku nur ueber die Facebook-Business-Verbindung vollstaendig unterstuetzt.
- Story-Link-Sticker werden von der Instagram Graph API nicht als interaktiver Sticker-Payload bereitgestellt.
- Automatische Kommentar-Autoresponder sind nicht Bestandteil der Postiz-Instagram-Integration.

## Fehlerquellen

- `Insufficient developer role`: Instagram-Konto wurde nicht als Tester hinzugefuegt oder Einladung nicht akzeptiert.
- Professioneller Instagram-Account fehlt.
- Redirect-URI ist nicht exakt eingetragen.
- App-Berechtigungen wurden noch nicht genehmigt.
