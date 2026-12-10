# Example: meeting prep (call plan)

> Fictional example (Werkplan GmbH). Company, people and numbers are made up.

## Input

Calendar entry tomorrow 10:00, "Werkplan / Muster Maschinenbau, first call". One hour before, `sales-meeting-vorbereitung` runs and reads:
- Email thread: positive reply to variant A ("Yes, please send it. We just had two breakdowns on the press.")
- LinkedIn: Ms Muster has been managing director for 2 years, before that head of production.
- Website: 140 employees, two sites.
- CRM: contact plus note, no deal yet (correct, a deal comes only after the qualified meeting).

## Result (one phone screen)

```
Goal: Find out whether press downtime is a budget topic for Q1 and who else decides.
Blockers (max. 4):
- Decision maker unclear (two sites) · Source: website
- Urgency unclear (two breakdowns, cost unknown) · Source: email 12.11.
Questions:
- What happened in the two press breakdowns, and what did they cost?
- How do you plan maintenance today, and who keeps it up to date?
- Who else decides with you if you want to change something?
- By when would something have to change for it to help you?
Questions/pitch: Only once she describes the breakdown: "That is exactly what the plan is for:
  it shows which machine is due next." Nothing more.
Agenda: understand breakdowns (10) · current maintenance (10) · walk through checklist (5) · next step (5)
Objections: "We have that in Excel" → "Who maintains the list when that person is sick?"
Commitment we ask for: second meeting with the head of maintenance in the calendar.
Next step: concept meeting within 10 days.
```

## Why it looks like this
- Goal and blockers at the top. Long dossiers were not read before the call.
- Questions before pitch. The pitch is one sentence and only an answer to what she said.
- No price in the plan: if she asks, `vorlagen/antworten.md` applies (question about price), and the price comes only from `firma/angebot.md`.
- Nothing is asked that is already in the email thread (the breakdowns are known, so the question is about their cost).
