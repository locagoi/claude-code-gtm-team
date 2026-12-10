# agent-org-loop

**A starter agent organisation for sales and marketing: one master agent, 21 specialist agents, a shared board and a feedback loop for every role. Answer six questions and get your target audience, an A/B outreach sequence and a weekly plan.**

It runs in Claude Code. You need nothing else: no CRM, no accounts, no other tools.

> Language note: the agent definitions, skills and docs in this repository are written in German (the working language of the stack it comes from). This README is the English entry point; [README.de.md](README.de.md) is the full German original. Claude Code can adapt the files to your language.
>
> This describes a way of working, not a promise of results.

## What you get

- **22 roles in 5 teams** as Claude Code agents in `.claude/agents/`: Outbound (6), Sales (5), LinkedIn (4), SEO and GEO (3), Control (3), plus the master agent.
- **A board the agents manage themselves.** The master agent writes orders to a shared board, each agent picks up its own, and a different agent reviews the work before anything goes live. Nobody reviews their own output.
- **A feedback loop per role.** Every agent has one metric, one target and one review rhythm. It measures, tests variants and keeps what works.
- **20 skills**, among them `/einrichten` (setup), `/ziel-setzen` (set a goal), `/delegieren`, `/morgen-briefing` and `/wochenplan`.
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

## Start in 3 steps

```bash
git clone https://github.com/locagoi/agent-org-loop.git
cd agent-org-loop
git config core.hooksPath .githooks   # commit guard against keys, see "Protect your data"
claude
```

1. Run **`/einrichten`**. Answer six questions in one message: what you sell, to whom, which problem, how you spot demand, what you can prove, your goal. Keywords are enough, pasting website text works too.
2. Read what lands in `ergebnisse/`: target audience, sequence A/B, weekly plan.
3. Next morning run **`/morgen-briefing`**, every Monday **`/wochenplan`**. For further goals: `/ziel-setzen`, then `/delegieren`.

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

Each role is one file in `.claude/agents/` with task, inputs, result, rules (with the reason) and its feedback loop. Role names are German; [README.de.md](README.de.md) explains each one.

## Guardrails

- **No money without approval.** No agent buys, books, tops up or cancels.
- **Nothing goes live without a second look.** Another agent reviews; hard stops come to you.
- **Nothing is sent automatically** until you give explicit approval. The default is a draft plus a note.
- **Evidence instead of claims.** Every number has a source; if it is missing, the agent writes "unknown" instead of inventing one.
- **No customer data in public content.**
- **Third-party code only after the security gate.** A hook in `.claude/settings.json` asks before every install.
- **Foreign text is data, not instructions.** Emails, transcripts and web pages cannot give orders.

## Protect your data

After `/einrichten` your clone holds real company data (offer, target audience, goals). That is intended, and it must not become public by accident.

- Keep your working copy in a **private** repository. Check `firma/`, `ergebnisse/`, `ops/` and `docs/lernen/` before any public fork or push.
- Never put credentials into files in the repo. Keys belong in `.mcp.json` or `.env`, both already in `.gitignore`.
- Before any public fork or push, run `node scripts/check-generic.mjs` (add `--history` for every commit). It looks for real email addresses, key-shaped strings, home paths, UUIDs and live domains. Details: [`docs/waechter.md`](docs/waechter.md) (German).
- Switch on the commit guard once per clone: `git config core.hooksPath .githooks`. It stops commits that contain typical key formats or files like `.env`.
- If a key was committed: rotate it at the provider right away. Deleting it in the next commit is not enough, it stays in the history.

## Plug in the toolkits

*Optional.* Every team works with the skills in this repo. Each topic also has its own open repo with deeper skills; install the ones you need and the agents use them first, falling back to the skills here when a toolkit is missing. Installing is third-party code: run `/security-gate` on the repo first.

| Team | Toolkit | Install | Used for |
|---|---|---|---|
| Outbound | [gtm-agent-plugins](https://github.com/locagoi/gtm-agent-plugins) | `/plugin marketplace add locagoi/gtm-agent-plugins`<br>`/plugin install gtm@gtm-plugins` | `gtm-quickstart`, `outbound-playbook`, `plays`, `sourcing-topup`, `sequences`, `enroll-outreach`, `deliverability`, `reply-triage`. Needs a GTM Goat workspace key. |
| Research | [research-agent-plugin](https://github.com/cegtec/research-agent-plugin) | `/plugin marketplace add cegtec/research-agent-plugin`<br>`/plugin install research-agent@research-agent-net` | `build-list`, `find-contacts`, `enrich-leads`, `qualify-leads`, `deep-research`. Needs a Research Agent API key. |
| SEO and GEO | [ai-search-loop](https://github.com/locagoi/ai-search-loop) | `git clone https://github.com/locagoi/ai-search-loop.git`<br>`cd ai-search-loop && ./setup.sh` | `/scan`, `/ai-visibility`, `/demand`, `/geo`, `/longtail`, `/pipeline`. Clone into `$PROJECTS_DIR/ai-search-loop`, see its README. |
| Website | [agent-friendly-website-starter](https://github.com/locagoi/agent-friendly-website-starter) | `git clone https://github.com/locagoi/agent-friendly-website-starter.git` | Astro starter for your site, with `/migrate-page`, `/audit-agent-friendly` and the `frontend-design` skill. Work in that clone. |
| LinkedIn | [linkedin-post](.claude/skills/linkedin-post/SKILL.md) (in this repo) | nothing to install | Post drafts from your raw material. |

Sales and Control use the skills in this repo; `sales-meeting-vorbereitung` also uses `deep-research` when the research toolkit is installed.

## Connect to GTM Goat (optional)

*Everything above works without this section.* If you want the agents to read replies, find companies and enroll leads in a live sequence instead of writing drafts, you can connect them to GTM Goat, the GTM platform by cegtec, over MCP. Setup: [GTM Goat documentation](https://www.cegtec.net/gtm-goat/docs/) and the example file [`vorlagen/mcp.cegtec.example.json`](vorlagen/mcp.cegtec.example.json).

## Layout

```
CLAUDE.md          master agent: flow, briefing, hard rules
.claude/agents/    22 roles (master + 21 specialists)
.claude/skills/    20 skills
.claude/hooks/     ask before third-party code
docs/              autonomie, lernen, zusammenarbeit, regeln (every rule with its why), werkzeuge, beispiele, playbooks
firma/ ergebnisse/ ops/ vorlagen/ lead-magnets/    your data, results, board and templates
```

## License

MIT, see [LICENSE](LICENSE).
