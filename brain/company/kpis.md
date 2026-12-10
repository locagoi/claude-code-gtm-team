---
type: kpis
date: <YYYY-MM-DD>
source: <human, YYYY-MM-DD>
owner: <name or role>
---
# KPIs

Every loop in `loops/` reads this file. A loop without a target, a baseline and its thresholds here does not give a verdict: it reports "unclear, thresholds not set".

## North star
- **Metric:** <positive replies per week | new MRR per month>
- **Baseline:** <value, period, source>
- **Target:** <value>
- **Check date:** <YYYY-MM-DD>

## One main KPI per loop
Only the main KPI is optimized. A change that has not moved it after the minimum n is stopped.

| Loop | Main KPI | Baseline (value, period, source) | Target | Check date | Owner |
|---|---|---|---|---|---|
| Outbound | positive replies per week | | | | |
| Strategy | share of positives from the target ICP | | | | |
| Sales | meetings to won deals | | | | |
| LinkedIn | conversations or leads from posts | | | | |
| AI Search | citations in AI answers, visitors from AI | | | | |
| Hub | new MRR against target | | | | |

## Efficiency and cost per loop
| Loop | Efficiency KPI | Baseline | Target | Cost KPI | Baseline | Target |
|---|---|---|---|---|---|---|
| Outbound | messages per positive | | | cost per positive | | |
| Strategy | positive rate per segment and persona | | | cost per positive by segment | | |
| Sales | calls per meeting | | | cost per unit of new MRR | | |
| LinkedIn | leads per post | | | time per post | | |
| AI Search | pages per new citation | | | cost per page | | |
| Hub | cost per lead | | | time and tokens per result | | |

## Thresholds (you set them, nobody else)
These are placeholders. Replace `<set>` with your own value. No agent fills them in and no toolkit ships a default.

| Name | Meaning | Value |
|---|---|---|
| `MIN_MESSAGES` | messages sent per variant before an outbound verdict | <set> |
| `MIN_POSITIVES` | positive replies per variant before an outbound verdict | <set> |
| `MAX_EMAILS_PER_POSITIVE` | emails per real positive reply above which a sequence is rebuilt, not scaled | <set> |
| `CADENCE_DAYS` | delays between outbound steps, in days | <set> |
| `MIN_MEETINGS` | meetings before a sales verdict | <set> |
| `MIN_DEALS` | closed deals (won or lost) before an ICP or persona change | <set> |
| `MIN_POSTS` | posts per hook or format before a LinkedIn verdict | <set> |
| `MIN_OBS` | citation observations per prompt, before and after a change | <set> |
| `MIN_DAYS` | days a change must run before it is judged | <set> |
| `EFFECT` | change in the main KPI that counts as "works" | <set> |
| `MAX_COST_PER_POSITIVE` | above this, the outbound loop proposes a stop | <set> |
| `BUDGET_PER_WEEK` | money, tokens and hours the loops may use per week | <set> |

## History
| Date | KPI | Old value | New value | Why | Source |
|---|---|---|---|---|---|
