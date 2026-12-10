# Templates

Scaffolds that the agents fill in. Placeholders are in angle brackets. Every placeholder with a price, number or result is filled only from `firma/angebot.md` or `firma/belege.md`. If the value is missing, the gap marker `<GAP: ...>` stays in place and the agent reports the gap to `ops/inbox/master/`.

| File | What for | Who uses it |
|---|---|---|
| `antworten.md` | Reply per category: positive, later, no need, wrong person, unsubscribe, price question | outbound-antworten |
| `linkedin-vernetzung.md` | Connection request and follow-ups | outbound-kaltakquise |
| `angebot.md` | Decision offer and final offer | sales-angebot |
| `meeting-leitfaden.md` | Questions per call stage instead of a pitch | sales-meeting-vorbereitung |
| `mcp.cegtec.example.json` | Optional MCP connection to GTM GOAT (endpoint `https://app.cegtec.net/api/mcp`, workspace key; docs: https://www.cegtec.net/gtm-goat/docs/), see `docs/werkzeuge.md` | Human, once |

Templates are starting points. As soon as there are your own messages that the human wrote, changed or praised, those take precedence (learning the style, `docs/lernen.md`).
