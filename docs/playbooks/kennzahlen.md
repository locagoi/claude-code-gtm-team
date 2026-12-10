# Playbook: metrics for outbound

One metric decides whether a campaign is scaled, rebuilt or stopped: **emails per real positive reply.**

## The metric

```
Emails per positive = emails sent in the arm ÷ real positive replies in the arm
```

- **Real positive** means: the right role, real interest in a conversation or the magnet. Not: out-of-office notice, automatic reply, "we already have that", "not interested, thanks". Why: automatic replies faked successes.
- Measured per arm (variant), not per campaign. Why: otherwise a good arm hides a bad one.
- Open rates do not count. There is no tracking, and opens say nothing about meetings.

## The threshold: `MAX_EMAILS_PER_POSITIVE`

| Emails per positive | Meaning | What happens |
|---|---|---|
| below `MAX_EMAILS_PER_POSITIVE` | The combination of target group, signal and copy works | Scale: more volume from the same source (human approval) |
| above `MAX_EMAILS_PER_POSITIVE` | It does not work | Do NOT ramp up the same source. Rebuild (see below) |
| no positive after `MAX_EMAILS_PER_POSITIVE` emails | It does not work at all | Stop the arm, record the hypothesis as disproved |

There is no universal value. Derive it from your margin: the higher the deal value, the more emails per positive you can afford. Enter your value in `firma/kennzahlen.md`.

## Above `MAX_EMAILS_PER_POSITIVE`: rebuild instead of ramping up

Why: volume never brought more positives. It only burned mailboxes, domains and contacts. More of the wrong thing stays wrong.

1. **Find the pattern of the positives.** What do the real positives have in common (industry, size, role, signal, region, variant)? See `zielgruppe-aus-positiven.md`.
2. **Build a lookalike.** A new list only of companies and people that match this pattern.
3. **Test new copy.** A new arm with a different hook that fits the pattern.
4. **Test with more volume** until each arm has enough n.
5. **Scale only below `MAX_EMAILS_PER_POSITIVE`.**

## Enough n

- Below `MAX_EMAILS_PER_POSITIVE` emails per arm there is no verdict, only "unclear, extend". Why: lucky hits were celebrated as breakthroughs and then scaled.
- An arm counts as a winner only if it is clearly better at comparable volume. At 1 versus 2 positives there is no winner.
- Do not change running arms mid-test without recording it as a variable.

## The chain behind it

If the metric is bad, the cause is at one of these stages. Check from top to bottom:

| Stage | Metric | Bad if |
|---|---|---|
| Delivery | Inbox rate in the placement test | below 80 % |
| Contacts | Share of valid addresses after verification | bounces above 3 % |
| Target group | Share of "wrong person" or "no need" replies | high compared with "later" |
| Copy | Replies overall, but few positive | many replies, few positives |
| Replies | Time to respond to a positive | over 24 hours |
| Meeting | Positives to booked meeting | below 50 % |

## Where the numbers live
- Emails sent and replies: in the sequence tool (recommended: GTM GOAT MCP or the `gtm` plugin from `locagoi/gtm-outbound-skills`). Without a connection: enter them by hand every week in `firma/kennzahlen.md`.
- Reply classification: `outbound-antworten`.
- The master agent recounts the numbers itself before every briefing.
