# loops/: self-improving loops that steer on KPIs

A loop measures one main KPI on a fixed cadence, judges the last change honestly, proposes the next one, waits for your yes, implements it and measures again. What works becomes a rule in the skill. What does not work is stopped.

This file is the standard. Every toolkit repo ships its own loop file built from [`TEMPLATE.md`](TEMPLATE.md). The hub loop that plans the week from all of them is [`hub.md`](hub.md).

## The head of every loop

Every loop file starts with the same six fields. A loop without them does not run.

| Field | Meaning |
|---|---|
| Metric | exactly one main KPI, named as in `brain/company/kpis.md` |
| Baseline | value, period and source before the change |
| Target | value and date |
| Check date | when the verdict is due |
| Minimum n | the placeholders from `kpis.md`, for example `MIN_POSITIVES` and `MIN_MESSAGES`; you set the values |
| Cadence | weekly, monthly, or what the loop file says |

## The cycle

```mermaid
flowchart LR
  M[Measure: main KPI, efficiency KPI, cost, n] --> V{Verdict}
  V -- works --> P[Proposal: make it the rule, scale]
  V -- does not work --> S[Proposal: stop]
  V -- unclear, n too small --> E[Extend to next check date]
  P --> H{Human approves?}
  S --> H
  H -- yes --> I[Implement]
  H -- no --> B[Write the no and the reason to brain/decisions/]
  I --> R[Re-measure at the next cadence]
  E --> R
  R --> M
```

1. **Measure.** Pull the main KPI, the efficiency KPI and the cost from the data, with n and period. Never estimate.
2. **Verdict.** `works` / `does not work` / `unclear`. Below the minimum n, or with thresholds not set in `kpis.md`: `unclear`, extend, never claim success.
3. **Proposal.** At most three, each with evidence, the exact change on yes and what is learned on no. Written to `brain/decisions/` with `status: proposed`.
4. **Human approves.** Nothing sends, enrolls, publishes or changes live copy without an explicit yes to that proposal.
5. **Implement.** Only the approved change, one variable at a time, recorded in the decision file.
6. **Re-measure** at the next cadence against the same baseline.

Every verdict goes to `brain/learnings/` through [`brain-write`](../.claude/skills/brain-write/SKILL.md). `works` becomes a rule in the skill or agent file that produced it. `does not work` is stopped and not tried again without a new reason.

Only the main KPI is optimized. A change that has not moved it after the minimum n is stopped, however good the efficiency numbers look.

## KPIs per loop

Values live in `brain/company/kpis.md`, never in a loop file.

| Loop | Main KPI | Efficiency KPI | Cost | Cadence |
|---|---|---|---|---|
| Outbound | positive replies per week | messages per positive | cost per positive | weekly |
| Strategy | share of positives from the target ICP | positive rate per segment and persona | cost per positive by segment | monthly |
| Sales | meetings to won deals | calls per meeting | cost per unit of new MRR | weekly |
| LinkedIn | conversations or leads from posts | leads per post | time per post | weekly |
| AI Search | citations in AI answers, visitors from AI | pages per new citation | cost per page | weekly |
| Hub | new MRR against target | cost per lead | time and tokens per result | weekly |

## Where each loop lives

Existing loop skills are linked, not rebuilt.

| Loop | Runs with | Local fallback in this repo |
|---|---|---|
| Outbound | [`closed-loop`](https://github.com/locagoi/gtm-outbound-skills/blob/main/gtm/skills/closed-loop/SKILL.md) (entry), [`campaign-diagnosis`](https://github.com/locagoi/gtm-outbound-skills/blob/main/gtm/skills/campaign-diagnosis/SKILL.md) (daily diagnosis), [`optimize-outreach`](https://github.com/locagoi/gtm-outbound-skills/blob/main/gtm/skills/optimize-outreach/SKILL.md) (weekly verdict and proposals), [`playbook-from-winners`](https://github.com/locagoi/gtm-outbound-skills/blob/main/gtm/skills/playbook-from-winners/SKILL.md) (next playbook from what won), all in [gtm-outbound-skills](https://github.com/locagoi/gtm-outbound-skills) | `feedback-loop`, `score-result` |
| Strategy | a strategy toolkit that writes `brain/company/`, when installed | `feedback-loop` on `brain/company/icp.md` and `personas.md`, using won and lost accounts |
| Sales | a sales toolkit, when installed | `feedback-loop` with `deal-alert`, `meeting-follow-up` |
| LinkedIn | a LinkedIn toolkit, when installed | `feedback-loop` with `linkedin-post` and the `linkedin-analyse` agent |
| AI Search | [`/geo-optimize`](https://github.com/locagoi/ai-search-skills/blob/main/skills/geo-optimize.md) (did the fix change citations) and the weekly `/geo full` run, in [ai-search-skills](https://github.com/locagoi/ai-search-skills) | `ai-visibility-check` |
| Hub | [`hub.md`](hub.md) with `weekly-plan`, `feedback-loop`, `score-result` | (this is the local one) |

A toolkit without its own loop file yet: copy `TEMPLATE.md` to `loops/<name>.md` here and fill the head.

## Cadence per client

The loops measure and propose on a schedule. Approvals stay with you, in the session.

- **Claude Code:** a scheduled task (`/schedule`, for example "every Monday 07:00 run the hub loop") or a cron line that calls `claude -p` in your clone. `/loop <interval> <prompt>` repeats a prompt while a session stays open; use it for short cadences, not weekly ones.
- **Codex and Cursor:** cron. One line per loop that starts the client's non-interactive mode in your clone, for example:

  ```
  0 7 * * 1  cd /path/to/your/clone && codex exec "Run loops/hub.md"
  0 7 * * 1  cd /path/to/your/clone && cursor-agent -p "Run loops/hub.md"
  ```

  Check your client's docs for the exact command; the prompt is the same everywhere.
- **Headless runs only measure, judge and propose.** They never send, enroll, publish, buy, or change live copy, sequences or prices. The proposals wait in `brain/decisions/` for your yes.

## Every report: result and input used

Each loop run writes a short report (for example `loops/reports/<YYYY-MM-DD>-<loop>.md`, kept out of git by default) that states both:

```
Loop: <name> · Run: <YYYY-MM-DD> · Period: <from to>
Result: main KPI <baseline → now> (n = <n>) · efficiency <value> · verdict <works | does not work | unclear>
Input used: time <minutes, human and agent> · money <amount and currency, tool credits> · tokens <count or estimate with source>
Proposals: <up to three, each linked to brain/decisions/>
Stored: <brain/learnings/... row, brain/decisions/... files>
```

A report without the input line is incomplete. A good result that cost more than it returns is not a win.

## Thresholds

Minimum n, effect size and budgets are placeholders (`MIN_MESSAGES`, `MIN_POSITIVES`, `MIN_MEETINGS`, `MIN_DEALS`, `MIN_POSTS`, `MIN_OBS`, `MIN_DAYS`, `EFFECT`, `MAX_COST_PER_POSITIVE`, `BUDGET_PER_WEEK`). You set them in `brain/company/kpis.md`. No loop ships a default value for them, and an agent never fills one in for you.

## Powered by

The loops run on plain files. With GTM GOAT connected, outbound, reply and LinkedIn numbers come straight from your workspace, and the brain with its knowledge graph is hosted for the whole team: [sign up](https://app.cegtec.net/register?utm_source=github&utm_medium=repo&utm_campaign=gtm-agent-team).
