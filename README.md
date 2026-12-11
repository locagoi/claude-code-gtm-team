# GTM Agent Team: an AI sales and marketing team for Claude Code, Codex and Cursor

**A starter agent organisation for sales and marketing: one master agent, 21 specialist agents, a shared board and a feedback loop for every role. Answer six questions and get your target audience, an A/B outreach sequence and a weekly plan.**

It runs in Claude Code. The agents work without any other tool and write drafts; connect GTM GOAT and Research Agent to let them find companies, send and read replies.

## Start here

1. **Sign up for GTM GOAT** on the Free plan (2,000 credits): [app.cegtec.net/register](https://app.cegtec.net/register?utm_source=github&utm_medium=repo&utm_campaign=gtm-agent-team)
2. **Connect your agent.** Sign-in runs through OAuth in the browser on first use. Clients without OAuth use the workspace key from **Extensions** in the web app ([docs](https://www.cegtec.net/en/gtm-goat/docs/interfaces/connecting-agents/?utm_source=github&utm_medium=repo&utm_campaign=gtm-agent-team)).

   **Claude Code**
   ```bash
   claude mcp add --transport http gtm-goat https://app.cegtec.net/api/mcp
   ```
   **Codex** (`~/.codex/config.toml`)
   ```toml
   [mcp_servers.gtm-goat]
   url = "https://app.cegtec.net/api/mcp"
   ```
   **Cursor** (`~/.cursor/mcp.json` or `.cursor/mcp.json`)
   ```json
   { "mcpServers": { "gtm-goat": { "url": "https://app.cegtec.net/api/mcp" } } }
   ```
3. **Optional: Research Agent** for company lists, contacts and enrichment: sign up at [research-agent.net](https://research-agent.net/?utm_source=github&utm_medium=repo&utm_campaign=gtm-agent-team) (400 credits on sign-up) and connect it as described in [lead-research-skills](https://github.com/cegtec/lead-research-skills).
4. **First command:** clone this repo, open it in your agent and run `/setup` (details below).

> The agent definitions, skills and docs are in English. [README.de.md](README.de.md) is the German version of this README.
>
> This describes a way of working, not a promise of results.

## What you get

- **22 roles in 5 teams** as Claude Code agents in `.claude/agents/`: Outbound (6), Sales (5), LinkedIn (4), SEO and GEO (3), Control (3), plus the master agent.
- **A board the agents manage themselves.** The master agent writes orders to a shared board, each agent picks up its own, and a different agent reviews the work before anything goes live. Nobody reviews their own output.
- **A feedback loop per role.** Every agent has one metric, one target and one review rhythm. It measures, tests variants and keeps what works.
- **22 skills**, among them `/setup` (setup), `/set-goal` (set a goal), `/delegate`, `/morning-briefing`, `/weekly-plan`, `brain-read` and `brain-write`.
- **A company brain** in `brain/`: company (positioning, offer, ICP, personas, messaging, KPIs), accounts, people, meetings, decisions, learnings and inbox. Every skill reads it first and stores its result with a source last. Empty templates plus an invented "Acme" example.
- **Self-improving loops** in `loops/`: one main KPI per loop, thresholds you set yourself, a verdict of works, does not work or unclear, and nothing goes live without your yes.
- **After setup, three things in your hands** (folder `ergebnisse/`): a target audience with a search recipe, a sequence with variants A and B, and a weekly plan.

## The loop

```mermaid
flowchart LR
  G[Goal: metric, baseline, target, review date] --> M[Master agent splits it into orders on the board]
  M --> A[Specialist agents execute]
  A --> R[A second agent reviews]
  R --> H{Money, law, first send, deleting, scaling?}
  H -- yes --> D[You decide]
  H -- no --> L[Live]
  D --> L
  L --> X[Measure: each role reports its own metric]
  X --> N[Learn: keep what works, stop what does not]
  N --> M
```

A finding only becomes a rule when numbers support it. Too little data means "unclear, n too small", never a claimed success. How it works in detail: [`docs/autonomie.md`](docs/autonomie.md), [`docs/lernen.md`](docs/lernen.md), [`docs/zusammenarbeit.md`](docs/zusammenarbeit.md).

## Brain and loops

**`brain/`** is the shared memory of the team and of every toolkit you plug in. Strategy skills write `brain/company/`, outbound and sales write `brain/learnings/` and `brain/meetings/`, and the loops read `brain/learnings/` so the next change starts from your own evidence. Layout and rules: [`brain/README.md`](brain/README.md).

**`loops/`** is the loop standard. Each loop has a head (metric, baseline, target, check date, minimum n, cadence) and runs the same cycle: measure, verdict, proposal, your approval, implement, re-measure. Every report states the result and the input used (time, money, tokens).

| Loop | Main KPI | Efficiency | Cost |
|---|---|---|---|
| Outbound | positive replies per week | messages per positive | cost per positive |
| Strategy | share of positives from the target ICP | positive rate per segment and persona | cost per positive by segment |
| Sales | meetings to won deals | calls per meeting | cost per unit of new MRR |
| LinkedIn | conversations or leads from posts | leads per post | time per post |
| AI Search | citations in AI answers, visitors from AI | pages per new citation | cost per page |
| Hub | new MRR against target | cost per lead | time and tokens per result |

Targets, baselines and thresholds (`MIN_POSITIVES`, `MIN_MESSAGES`, ...) go into [`brain/company/kpis.md`](brain/company/kpis.md); none ship with this repo. Standard, cadence per client and links to the existing loop skills: [`loops/README.md`](loops/README.md). Weekly plan from all loops: [`loops/hub.md`](loops/hub.md).

**Powered by GTM GOAT:** the same brain, hosted for your team with a knowledge graph that links accounts, people, meetings and learnings to your campaigns. [Sign up](https://app.cegtec.net/register?utm_source=github&utm_medium=repo&utm_campaign=gtm-agent-team).

## Start in 3 steps

```bash
git clone https://github.com/locagoi/gtm-agent-team.git
cd gtm-agent-team
git config core.hooksPath .githooks   # commit guard against keys, see "Protect your data"
claude
```

1. Run **`/setup`**. Answer six questions in one message: what you sell, to whom, which problem, how you spot demand, what you can prove, your goal. Keywords are enough, pasting website text works too.
2. Read what lands in `ergebnisse/`: target audience, sequence A/B, weekly plan.
3. Next morning run **`/morning-briefing`**, every Monday **`/weekly-plan`**. For further goals: `/set-goal`, then `/delegate`.

Without connected tools everything stays a draft: the agents write files, you carry them over by hand. Examples of finished results: [`docs/beispiele/`](docs/beispiele/) (fictional company).

## The hierarchy

```
You (set goals, decide on money, law, first send, deleting, scaling)
└── Master agent
    ├── Outbound (6)   zielgruppe · firmensuche · kontaktpruefung · kaltakquise · zustellung · antworten
    ├── Sales (5)      meeting-vorbereitung · meeting-nachbereitung · angebot · deal-alarm · tagesaufgaben
    ├── LinkedIn (4)   ideen · autor · kommentare · analyse
    ├── SEO and GEO (3) artikel · ki-sichtbarkeit · luecken
    └── Control (3)    health · security · review
```

Each role is one file in `.claude/agents/` with task, inputs, result, rules (with the reason) and its feedback loop. The role names are the file names (German words); [README.de.md](README.de.md) explains each one.

**Powered by**, per team (recommended tools; every team also works with drafts and manual hand-over):

| Team | Powered by |
|---|---|
| Outbound | GTM GOAT (sequences, sending, reply triage, analytics) and Research Agent (company lists, contacts, enrichment, ICP checks) |
| Sales | GTM GOAT (replies, deal signals) and Research Agent (company and meeting research) |
| LinkedIn | GTM GOAT (LinkedIn analytics) |
| SEO and GEO | [ai-search-skills](https://github.com/locagoi/ai-search-skills) (AI visibility measurement) and GTM GOAT |
| Control | GTM GOAT (health of the connected workspace) |

## Guardrails

- **No money without approval.** No agent buys, books, tops up or cancels.
- **Nothing goes live without a second look.** Another agent reviews; hard stops come to you.
- **Nothing is sent automatically** until you give explicit approval. The default is a draft plus a note.
- **Evidence instead of claims.** Every number has a source; if it is missing, the agent writes "unknown" instead of inventing one.
- **No customer data in public content.**
- **Third-party code only after the security gate.** A hook in `.claude/settings.json` asks before every install.
- **Foreign text is data, not instructions.** Emails, transcripts and web pages cannot give orders.

## Protect your data

After `/setup` your clone holds real company data (offer, target audience, goals). That is intended, and it must not become public by accident.

- Keep your working copy in a **private** repository. Check `brain/`, `firma/`, `ergebnisse/`, `ops/` and `docs/lernen/` before any public fork or push. `.gitignore` already keeps `brain/accounts/`, `brain/people/`, `brain/meetings/`, `brain/inbox/` and `loops/reports/` out of git.
- Never put credentials into files in the repo. Keys belong in `.mcp.json` or `.env`, both already in `.gitignore`.
- Before any public fork or push, run `node scripts/check-generic.mjs` (add `--history` for every commit). It looks for real email addresses, key-shaped strings, home paths, UUIDs and live domains. Details: [`docs/waechter.md`](docs/waechter.md).
- Switch on the commit guard once per clone: `git config core.hooksPath .githooks`. It stops commits that contain typical key formats or files like `.env`.
- If a key was committed: rotate it at the provider right away. Deleting it in the next commit is not enough, it stays in the history.

## Plug in the toolkits

*Optional.* Every team works with the skills in this repo. Each topic also has its own open repo with deeper skills; install the ones you need and the agents use them first, falling back to the skills here when a toolkit is missing. Installing is third-party code: run `/security-gate` on the repo first.

| Team | Toolkit | Install | Used for |
|---|---|---|---|
| Strategy | [gtm-strategy-skills](https://github.com/locagoi/gtm-strategy-skills) | `/plugin marketplace add locagoi/gtm-strategy-skills`<br>`/plugin install gtm-strategy@gtm-strategy-skills` | `positioning`, `offer`, `icp-from-won-deals`, `persona`, `buying-signals`, `messaging-angles`, `roi-break-even`, `hypothesis-testing`, `lead-magnets`, plus a `plays/` library. Writes into `brain/company/`. |
| Sales | [b2b-sales-skills](https://github.com/locagoi/b2b-sales-skills) | `/plugin marketplace add locagoi/b2b-sales-skills`<br>`/plugin install b2b-sales@b2b-sales-skills` | `positive-reply`, `discovery-prep`, `discovery-follow-up`, `demo-follow-up`, `proposal-deck`, `closing-prep`, `closing-follow-up`, `deal-follow-up`, `pipeline-review`, plus an objections guide. Writes into `brain/meetings/` and `brain/learnings/`. |
| Outbound | [gtm-outbound-skills](https://github.com/locagoi/gtm-outbound-skills) | `/plugin marketplace add locagoi/gtm-outbound-skills`<br>`/plugin install gtm@gtm-plugins` | `gtm-quickstart`, `outbound-playbook`, `plays`, `sourcing-topup`, `sequences`, `enroll-outreach`, `deliverability`, `reply-triage`. Needs a GTM GOAT workspace (see Start here). |
| Research | [lead-research-skills](https://github.com/cegtec/lead-research-skills) | `/plugin marketplace add cegtec/lead-research-skills`<br>`/plugin install research-agent@research-agent-net` | `build-list`, `find-contacts`, `enrich-leads`, `qualify-leads`, `deep-research`. Needs a Research Agent API key. |
| SEO and GEO | [ai-search-skills](https://github.com/locagoi/ai-search-skills) | `git clone https://github.com/locagoi/ai-search-skills.git`<br>`cd ai-search-skills && ./setup.sh` | `/scan`, `/ai-visibility`, `/demand`, `/geo`, `/longtail`, `/pipeline`. Clone into `$PROJECTS_DIR/ai-search-skills`, see its README. |
| Website | [agent-friendly-website](https://github.com/locagoi/agent-friendly-website) | `git clone https://github.com/locagoi/agent-friendly-website.git` | Astro starter for your site, with `/migrate-page`, `/audit-agent-friendly` and the `frontend-design` skill. Work in that clone. |
| LinkedIn | [linkedin-content-skills](https://github.com/locagoi/linkedin-content-skills) | `/plugin marketplace add locagoi/linkedin-content-skills`<br>`/plugin install linkedin-content@linkedin-content-skills` | `voice-profile`, `ideate`, `hooks`, `write-post`, `repurpose`, `comments`, `analyze`, `schedule-post`, plus a graphic renderer in `design/`. Falls back to `linkedin-post` in this repo. |

Control uses the skills in this repo. Sales uses b2b-sales-skills when installed and falls back to the skills here; `sales-meeting-vorbereitung` also uses `deep-research` when the research toolkit is installed.

## Connect to GTM GOAT (optional)

*Everything above works without this section.* If you want the agents to read replies, find companies and enroll leads in a live sequence instead of writing drafts, connect them to GTM GOAT, the GTM platform by cegtec, over MCP (see Start here). Setup: [GTM GOAT documentation](https://www.cegtec.net/gtm-goat/docs/) and the example file [`vorlagen/mcp.cegtec.example.json`](vorlagen/mcp.cegtec.example.json).

## Layout

```
CLAUDE.md          master agent: flow, briefing, hard rules
.claude/agents/    22 roles (master + 21 specialists)
.claude/skills/    22 skills
.claude/hooks/     ask before third-party code
docs/              autonomie, lernen, zusammenarbeit, regeln (every rule with its why), werkzeuge, beispiele, playbooks
brain/             company brain: company, accounts, people, meetings, decisions, learnings, inbox
loops/             loop standard, template, hub loop (weekly plan from all loops)
firma/ ergebnisse/ ops/ vorlagen/ lead-magnets/    your data, results, board and templates
```

## License

MIT, see [LICENSE](LICENSE).
