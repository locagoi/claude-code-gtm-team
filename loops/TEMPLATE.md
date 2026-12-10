---
type: loop
name: <outbound | strategy | sales | linkedin | ai-search | hub | your own>
owner: <agent or person>
cadence: <weekly | monthly | ...>
status: draft | running | paused
---
# Loop: <name>

Copy this file to `loops/<name>.md` (or into your toolkit repo) and fill the head. The standard is in [`README.md`](README.md).

## Head
| Field | Value |
|---|---|
| Metric (main KPI) | <exactly as in `brain/company/kpis.md`> |
| Efficiency KPI | <...> |
| Cost KPI | <...> |
| Baseline | <value, period, source> |
| Target | <value, by YYYY-MM-DD> |
| Check date | <YYYY-MM-DD> |
| Minimum n | <placeholder names from `kpis.md`, e.g. `MIN_POSITIVES` and `MIN_MESSAGES`> |
| Cadence | <weekly, Monday> |

## What this loop may change
- **On its own:** <measure, write reports, write proposals, set up the next test as a draft>
- **Only after a yes:** <anything that sends, enrolls, publishes, spends money or changes live copy, sequences, prices or targeting>

## Data sources
| Number | Source (tool, file, report) |
|---|---|
| Main KPI | <...> |
| Efficiency KPI | <...> |
| Cost | <tool credits, invoices, time log, token log> |

## Each run
1. `brain-read`: kpis, learnings for this loop, open decisions.
2. Measure main KPI, efficiency KPI, cost, n. Same definition as the baseline.
3. Verdict per running change: works / does not work / unclear. Below minimum n or thresholds not set: unclear, extend.
4. At most three proposals to `brain/decisions/` (`status: proposed`), each with evidence, change on yes, learning on no.
5. Report with result and input used (time, money, tokens), format in `README.md`.
6. `brain-write`: one row per verdict in `brain/learnings/`.

## After approval
- Implement only the approved change, one variable at a time, and note it in the decision file.
- `works` on the next check: the rule goes into <skill or agent file>.
- `does not work`: stop it, row in `does-not-work.md`.

## Existing skills this loop uses
<links to the real skills, for example a closed loop or diagnosis skill in a toolkit repo; do not rebuild them here>

## Run log
| Run | Verdict | Proposals | Approved | Report |
|---|---|---|---|---|
