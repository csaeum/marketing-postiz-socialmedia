# Postiz Social Provider einrichten

Diese Dokumente beschreiben, wie du die benoetigten OAuth-Apps/API-Keys fuer deine self-hosted Postiz-Installation erstellst und danach die Kanaele in Postiz verbindest.

## Voraussetzungen

- Postiz ist oeffentlich per HTTPS erreichbar, z. B. `https://postiz.example.com`.
- `MAIN_URL`, `FRONTEND_URL` und `NEXT_PUBLIC_BACKEND_URL` in `.env` zeigen auf diese oeffentliche URL.
- Die Redirect-URLs in den Anbieter-Portalen verwenden exakt deine Postiz-Domain.
- Nach jeder Aenderung an `.env` wird der Container neu erstellt: `docker compose down && docker compose up -d`.
- Secrets niemals in Tickets, Chat, Screenshots oder Git-Commits teilen.

## Dokumente

- [Facebook](facebook.md)
- [Instagram](instagram.md)
- [Pinterest](pinterest.md)
- [LinkedIn](linkedin.md)
- [Google My Business / Google Business Profile](google-my-business.md)

## Postiz Channel verbinden

Nachdem die passenden Variablen in `.env` gesetzt und Postiz neu gestartet wurde:

1. In Postiz anmelden.
2. `Add Channel` oeffnen.
3. Den gewuenschten Anbieter auswaehlen.
4. Beim Anbieter autorisieren.
5. Nach der Rueckleitung pruefen, ob der Channel in Postiz erscheint.

## Wichtige Redirect-URL-Regel

Fuer deine produktive Docker-/Traefik-Installation immer die oeffentliche HTTPS-URL verwenden:

```text
https://DEINE-POSTIZ-DOMAIN/integrations/social/ANBIETER
```

Die offiziellen Docker-Beispiele mit `http://localhost:5000/...` gelten nur fuer lokale Tests ohne Reverse Proxy.
