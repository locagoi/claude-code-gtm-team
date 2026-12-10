---
type: loop
name: hub
owner: master
cadence: weekly, Monday
status: draft
---
# Loop: hub (weekly plan from all loops)

The hub does not optimize a channel. It reads the reports of every other loop, checks the whole against the north star and turns it into one plan for the week. The standard is in [`README.md`](README.md).

## Head
| Field | Value |
|---|---|
| Metric (main KPI) | new MRR against target (`brain/company/kpis.md`) |
| Efficiency KPI | cost per lead |
| Cost KPI | time and tokens per result |
| Baseline | <value, period, source; from `kpis.md`> |
| Target | <from `kpis.md`> |
| Check date | <from `kpis.md`> |
| Minimum n | the minimums of the loops it reads; it adds none of its own |
| Cadence | weekly, Monday, before `/weekly-plan` |

## What this loop may change
- **On its own:** read reports, sort `brain/inbox/`, write the weekly plan, write proposals, reassign loop owners on the board.
- **Only after a yes:** budget shifts between loops, scaling a winner, stopping a loop, anything that sends or spends.

## Inputs
- The latest report of every loop (`loops/reports/`), and the loop files in the installed toolkits.
- `brain/company/kpis.md`: north star, main KPI per loop, thresholds, budget.
- `brain/learnings/`: rows of the last week.
- `brain/decisions/`: `proposed` (waiting for you) and `approved` (to implement this week).
- `brain/inbox/`: unsorted items.

## Each run
1. `brain-read`.
2. **One table across loops:**

   | Loop | Main KPI: baseline → now (n) | Verdict | Efficiency | Input used (time, money, tokens) | Open proposals |
   |---|---|---|---|---|---|

   A loop without a report this week is a finding, not a blank row.
3. **North star check:** on track, behind, or unclear for the check date. One sentence why, with the number.
4. **Bottleneck:** the one loop whose main KPI limits the north star most. Name it.
5. **Inbox:** move every item to its folder with a source, or delete it.
6. **Weekly plan:** hand the bottleneck, the approved decisions and the extended tests to `/weekly-plan`. At most three decisions for you, each with a recommendation and the consequence of no.
7. **Report** with result and input used, format in `README.md`.
8. `brain-write`: proposals to `brain/decisions/`, cross loop learnings to `brain/learnings/`.

## Rules
- The hub does not override a loop's verdict. It can only ask for a re-measure.
- A loop that has not moved its main KPI after its minimum n gets a stop proposal, even if its efficiency improved.
- Budget per week comes from `BUDGET_PER_WEEK` in `kpis.md`. If it is not set, the hub proposes nothing that costs money.

## Existing skills this loop uses
`weekly-plan`, `morning-briefing`, `feedback-loop`, `score-result`, `delegate` (this repo).

## Run log
| Run | North star | Bottleneck | Decisions asked | Report |
|---|---|---|---|---|
