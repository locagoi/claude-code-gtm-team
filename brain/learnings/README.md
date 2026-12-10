# learnings/: what works and what does not

Three files, one row per learning, newest at the bottom. A row needs evidence and a date, or it does not go in.

| File | Verdict | What happens next |
|---|---|---|
| `works.md` | the main KPI moved in the expected direction, with at least the minimum n | becomes a rule in the skill or agent that produced it |
| `does-not-work.md` | it did not move, or got worse, with at least the minimum n | the change is stopped; it is not tried again without a new reason |
| `unclear.md` | n below the minimum from `company/kpis.md`, or thresholds not set | keep running until the next check date; never reported as success |

Rules:
- Minimum n and effect size come from `company/kpis.md`. If they are not set there, the verdict is `unclear`.
- A row moves from `unclear.md` to one of the other files with a new dated row; the old row is marked `moved`.
- A rule that later fails is not deleted: add a row to `does-not-work.md` that names the old row.
- Written by `brain-write`, usually at the end of a loop run (`loops/`) or of `score-result`.

Row format: [`_template.md`](_template.md). Invented example rows: [`_example-acme.md`](_example-acme.md).
