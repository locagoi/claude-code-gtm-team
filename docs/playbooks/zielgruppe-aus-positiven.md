# Playbook: derive the target group from the positives

The target group in `firma/zielgruppe.md` starts as a guess. After the first real positives it becomes a statement with evidence. Owner: `outbound-zielgruppe`.

Why: the target group you think up at your desk is rarely the one that replies. The data of the positives knows better.

## When
- As soon as a sequence has 10 real positives, then monthly.
- Immediately when a sequence is above `MAX_EMAILS_PER_POSITIVE` emails per positive (see `kennzahlen.md`).

## Steps

1. **Collect the positives.** All real positives of the last 90 days, from the sequence tool (recommended: GTM GOAT MCP) or from `outbound-antworten`. Only real positives (see `kennzahlen.md`).
2. **Build a comparison group.** Contacts without a positive reply from the same sequences.
3. **Record attributes per contact.** Industry, size, region, role, seniority level, signal (which one, how old), variant, channel, sender mailbox.
4. **Compare.** Per attribute: share among the positives versus share among all contacted.

```
| Attribute | Value | Positives (n) | Share of positives | Share of contacted | Factor |
|---|---|---|---|---|---|
| Role | Managing director | 9 | 75 % | 40 % | 1.9 |
| Signal | Job posting < 4 weeks | 8 | 67 % | 30 % | 2.2 |
```

Factor = share of positives ÷ share of contacted. Above 1.5 is a candidate for the pattern.

5. **Calculate, do not let it be estimated.** Do counts and comparisons in a script or the spreadsheet, never in an AI column. Why: an AI check step compared numbers wrongly and discarded a quarter of matching, paid records.
6. **Record with n and certainty.** Every statement carries n and an assessment: proven (n ≥ 10 and a clear factor), hint (n 5 to 9), could be chance (n < 5).
7. **Update `firma/zielgruppe.md`** with date and source per line. Do not delete old criteria, mark them as "replaced on".
8. **Lookalike order** to `outbound-firmensuche`: new companies and people that match the pattern. Own data first (existing contacts, earlier conversations), external search as a fallback (recommended: Research Agent MCP or the plugin `cegtec/lead-research-skills`).
9. **New copy** to `outbound-kaltakquise`: one arm whose hook fits the pattern.

## What does not follow from it
- No new criterion from two positives. n too small means observe, not claim.
- No exclusions just because a group has not replied yet, as long as its n is small.

## Learn from no as well
Replies like "no need, because ..." and "wrong person, the right one is ..." are data. They show exclusions and the right role. That is why `vorlagen/antworten.md` asks a learning question on "no need".
