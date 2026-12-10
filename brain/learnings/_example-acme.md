# Example rows (invented, Acme Inspection)

> **Example, not data.** All values are invented. The thresholds Acme used are its own and are not shown.

**works.md**

| Date | Learning | Loop | Main KPI: before → after | n | Period | Evidence (source) | Status | Rule or stop in |
|---|---|---|---|---|---|---|---|---|
| 2026-02-02 | "Same day status" angle beats "cheaper than an auditor" | outbound | positives per week: 2 → 4 | above Acme's minimum | 2026-01-05 to 2026-02-01 | `loops/reports/2026-02-02-outbound.md` | rule | `.claude/agents/outbound-kaltakquise.md` |

**does-not-work.md**

| Date | Learning | Loop | Main KPI: before → after | n | Period | Evidence (source) | Status | Rule or stop in |
|---|---|---|---|---|---|---|---|---|
| 2026-02-02 | Price angle in the first message | outbound | positives per week: 2 → 1 | above Acme's minimum | 2026-01-05 to 2026-02-01 | `loops/reports/2026-02-02-outbound.md` | stopped | stopped |

**unclear.md**

| Date | Learning | Loop | Main KPI: before → after | n | Period | Evidence (source) | Status | Rule or stop in |
|---|---|---|---|---|---|---|---|---|
| 2026-02-02 | New location opening as signal | strategy | share of positives from ICP: n too small | below minimum | 2026-01-05 to 2026-02-01 | `loops/reports/2026-02-02-strategy.md` | hypothesis | extend to 2026-03-02 |
