---
name: offer-draft
description: 'Angebot als Entwurf mit Entscheidungstermin, plus Nachfass-Plan Tag 2, 5, 10. Nie ohne Freigabe raus.'
---

# Angebot entwerfen

## Voraussetzungen
- Entscheidungstermin ist vereinbart. Fehlt er: kein Angebot, sondern Aufgabe "Entscheidungstermin klären".

## Schritte
1. Stufe klären: Entscheidungsangebot (Optionen) oder finales, unterschriftsreifes Angebot.
2. Vorlage `vorlagen/angebot.md` füllen: Ausgangslage in den Worten des Kunden, Ziel, Leistung, Preis, Rabatt als eine Zeile, Zahlung zu Beginn, Entscheidungstermin.
3. Begleitmail als Entwurf.
4. Vorlage an den Menschen zur Freigabe.
5. Nach Versand: Nachfass-Entwürfe für Tag 2, 5, 10 anlegen. Nach Tag 10 ohne Reaktion: "keine Entscheidung", Wiedervorlage setzen.

## Nie
- Senden ohne Freigabe. Preise oder Bedingungen außerhalb von `firma/angebot.md`. Erfundene Referenzen.
- Preise raten oder schätzen. Fehlt ein Preis in `firma/angebot.md`, bleibt `<LÜCKE: Preis für ...>` stehen, das Angebot geht nicht zur Freigabe, die Lücke geht an `ops/inbox/master/`.
