# firma/: your context

You fill in these files once, fastest with `/setup`. All agents read them. The better they are, the fewer questions the agents ask.

| File | Content |
|---|---|
| `angebot.md` | What you sell, to whom, pricing logic, conditions |
| `zielgruppe.md` | Target criteria, personas, exclusions (later maintained by `outbound-zielgruppe`) |
| `belege.md` | Every number and every claim that may go outside, with its source |
| `stil.md` | How you write, examples, what must never appear |
| `einwaende.md` | Common objections and your answers |
| `kennzahlen.md` | Goals, baselines, daily targets, review dates |
| `ki-fragen.md` | Questions for which AI assistants should recommend you |
| `werkzeuge.md` | Which connections exist. Without a connection everything stays a draft |

Never copy values from `docs/beispiele/`. They belong to a fictional company.

**Brain:** the shared layout for all toolkits is `brain/` (see `brain/README.md`). `firma/` stays because `/setup` and the agents read these paths; it maps to `brain/company/`. `brain-read` reads both.
