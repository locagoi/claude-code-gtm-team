# brain/: your company brain

One place where every agent and every toolkit reads context before a task and stores its result after it. You fill it yourself, with your own evidence. It starts empty on purpose.

> Keep the filled brain in a **private** repository. It will hold your positioning, your prices, your accounts and the people you talk to. See "Protect your data" in the README.

## Structure

```
brain/
  company/      who you are: positioning, offer, icp, personas, messaging, kpis
  accounts/     one file per company you sell to or talk to
  people/       one file per person (contact, champion, partner)
  meetings/     one file per meeting: summary, decisions, next steps
  decisions/    one file per decision: options, choice, owner, check date
  learnings/    works / does not work / unclear, each with evidence and date
  inbox/        raw input that is not sorted yet (notes, pasted text, unverified claims)
```

Helper files:

- `_template.md` (in `accounts/`, `people/`, `meetings/`, `decisions/`, `learnings/`, `inbox/`): the empty form. Copy it, never fill it in place. In `company/` the six files are the forms themselves; fill them in place.
- `_example-acme.md` (in every folder): a filled example for the invented company **Acme Inspection**. It is an example, not data. Never copy values from it.

Files that start with `_` are skipped by `brain-read`.

## Conventions

- **One file, one thing.** File names: `accounts/<company-slug>.md`, `people/<first-last>.md`, `meetings/<YYYY-MM-DD>-<slug>.md`, `decisions/<YYYY-MM-DD>-<slug>.md`, `inbox/<YYYY-MM-DD>-<slug>.md`. The `company/` files and the three `learnings/` files exist once.
- **Front matter on top** with at least `type`, `date` (ISO, `YYYY-MM-DD`) and `source`.
- **Every fact has a source:** a file, a link, a tool result with its run or report id, a meeting, or "human, <date>". No source, no fact: it goes to `inbox/` as unverified.
- **Links between files** as `[[accounts/acme-inspection]]`. That is how the brain becomes a graph you can walk: account to people to meetings to decisions.
- **Append, do not overwrite.** A value that changes gets a new dated line; the old one is marked `superseded`, not deleted.
- **Dates are absolute.** "Last week" turns into a date before it is stored.

## Who reads and writes what

The same layout is used across all toolkits that plug into this repo, so the system improves with your own evidence:

| Who | Reads | Writes |
|---|---|---|
| Strategy skills (positioning, offer, ICP, personas, messaging) | `learnings/`, `accounts/`, `meetings/` | `company/` |
| Outbound skills and agents | `company/`, `learnings/` | `learnings/`, `accounts/`, `people/` |
| Sales skills and agents | `company/`, `accounts/`, `people/`, `meetings/` | `meetings/`, `accounts/`, `learnings/` |
| LinkedIn and AI search skills | `company/`, `learnings/` | `learnings/` |
| Loops (`loops/`) | `company/kpis.md`, `learnings/` | `learnings/`, `decisions/` |
| You | everything | `decisions/`, `inbox/`, any correction |

The two skills that do this: [`brain-read`](../.claude/skills/brain-read/SKILL.md) before every task, [`brain-write`](../.claude/skills/brain-write/SKILL.md) as the last step of every skill.

## How it relates to the older folders

This repo started with `firma/`, `ergebnisse/` and `docs/lernen/`. They stay where they are, because `/setup`, the agent files, `.gitignore` and the template guard use those paths. How they map:

| Older folder | Brain folder | Rule |
|---|---|---|
| `firma/` (offer, target audience, evidence, style, objections, metrics) | `company/` | `/setup` still writes `firma/`. `brain-read` reads both. If they disagree, the newer dated value wins and the conflict goes to `inbox/`. |
| `docs/lernen/erkenntnisse.md` | `learnings/` | New learnings go to `learnings/`. Older entries stay where they are. |
| `docs/lernen/signale.md` | stays | Approvals and corrections by the human. Not a learning yet. |
| `ergebnisse/` | stays | Finished results to use today (target audience, sequence, weekly plan). The evidence behind them goes to `learnings/`. |

## Powered by

This folder works as plain Markdown in any clone. If you want it hosted, shared across your team and searchable as a knowledge graph (accounts, people, meetings, decisions and learnings linked to your campaigns and replies), GTM GOAT keeps the same brain for you: [sign up](https://app.cegtec.net/register?utm_source=github&utm_medium=repo&utm_campaign=gtm-agent-team).
