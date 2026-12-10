# Rhythm: what runs when

A proposal for a working day. Adjust the times. You start scheduled runs with Claude Code without the interface, for example via cron:

```
claude -p "/health-check" --agent kontrolle-health
```

Ready-made cron lines, permissions and notes on cost: `docs/automatisierung.md`.

| When | Who | What |
|---|---|---|
| every 2 h | kontrolle-health | Health check, restart stuck tasks |
| weekdays, early | outbound-zustellung | Placement tests of all mailboxes |
| weekdays, early | outbound-firmensuche, outbound-kontaktpruefung | Daily goal of new contacts per sequence |
| weekdays, early | sales-deal-alarm | Classify deals, report risks |
| weekdays, early | sales-tagesaufgaben | Top 5 revenue tasks |
| mornings | master agent | Morning briefing |
| ongoing | outbound-antworten | Sort replies, drafts, meetings |
| 1 h before every meeting | sales-meeting-vorbereitung | Call plan |
| after every meeting | sales-meeting-nachbereitung | CRM, draft, coaching |
| daily | linkedin-autor, linkedin-kommentare, linkedin-analyse | Post, comments, measurement |
| when backlog < 3 | linkedin-ideen | new ideas |
| Mon, Wed, Fri | seo-ki-sichtbarkeit → seo-luecken → seo-artikel | measure, gaps, article |
| Mondays | outbound-zielgruppe, linkedin-analyse, all | Weekly feedback loop |
| weekly | kontrolle-security | Setup check |
| Fridays | master agent | Review: repeated corrections become rules or skills |
