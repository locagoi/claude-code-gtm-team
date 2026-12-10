# Collaboration

## The files

| File | Who writes | Purpose |
|---|---|---|
| `ops/board.md` | Master agent creates rows, every agent maintains its own status | One row per task: owner, reviewer, status, deadline, review date |
| `ops/prioritaeten.md` | Master agent | Every new input sorted as P0, P1 or P2, instead of in order of arrival |
| `ops/tasks/<date>-<name>.md` | Owner and reviewer | Order, result, evidence, review, assessment, learning. Template: `ops/tasks/VORLAGE.md` |
| `ops/inbox/mensch/` | the human | Goals, notes, voice note transcripts |
| `ops/inbox/master/` | all agents | Questions, findings, health reports |
| `ops/inbox/<agent>/` | each agent | Handoffs and requests to one specific agent |
| `ops/security/` | `kontrolle-security` | Verdicts on third-party code |
| `docs/lernen/` | all | Signals and proven findings |

## Status of a task

The status values stay in German because the board and the scripts use them as identifiers: `neu` (new), `in-arbeit` (in progress), `zur-pruefung` (in review), `zurueck` (sent back), `wartet-auf-mensch` (waiting for the human), `fertig` (done), `gemessen` (measured).

```
neu → in-arbeit → zur-pruefung → fertig → gemessen
                       │
                       └→ zurueck (with finding) → in-arbeit
in-arbeit → wartet-auf-mensch (only on a hard stop)
```

## Who reviews whom

| Result | Reviewer |
|---|---|
| Everything that goes live (code, website, sequence, rule change) | `kontrolle-review` |
| Third-party code before installation | `kontrolle-security` |
| Contacts before the sequence | `outbound-kontaktpruefung` |
| New cold outreach copy | `outbound-zustellung` (placement test with exactly this copy), then `kontrolle-review` |
| Agent reports with numbers | Master agent recounts them itself |
| Posts, comments, offers, reply drafts | the human, by approval |
| Is everything running? | `kontrolle-health`, every two hours |
| Who reviews the reviewers? | Master agent, by spot check |

## Handoffs between the teams

```
outbound-zielgruppe → outbound-firmensuche → outbound-kontaktpruefung
      ▲                                              │
      │                                    outbound-kaltakquise ⇄ outbound-zustellung
      │                                              │
      └──────── real positives ◄── outbound-antworten ── meeting
                                                     │
                     sales-meeting-vorbereitung → call → sales-meeting-nachbereitung
                                                     │
                                  sales-angebot → sales-deal-alarm → sales-tagesaufgaben

linkedin-ideen → linkedin-autor → linkedin-kommentare → linkedin-analyse ─┐
      ▲                                                                   │
      └─────────────────── what leads to conversations ◄──────────────────┘

seo-ki-sichtbarkeit → seo-luecken → seo-artikel → kontrolle-review → live → re-measure
```

Questions from sales calls flow to LinkedIn as ideas and to SEO and GEO as questions. Positive replies from outbound sharpen the target audience.

## Escalation to the human

Only for **money, law, first send, deleting, scaling**. Then:
1. The agent sets status `wartet-auf-mensch` and writes ONE line in `ops/inbox/master/`: question, recommendation, consequence of a no.
2. The master agent bundles everything into the next morning briefing (three items at most). Urgent items go out right away.
3. The human's answer goes into the task file and, as a signal, into `docs/lernen/signale.md`.

The agents decide everything else themselves and give the reason in one sentence.

## Communication

- Always reply in the same thread.
- Keep it short. What the human reads fits on a phone screen.
- A fact has one place: the CRM for contact and deal, the task file for work status, `docs/lernen/` for what was learned. Link everywhere else.
